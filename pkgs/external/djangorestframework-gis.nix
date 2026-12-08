{
  buildPythonPackage,
  fetchPypi,
  djangorestframework,
  django-filter,
  setuptools,
}:

buildPythonPackage rec {
  pname = "djangorestframework-gis";
  version = "1.3.0";

  src = fetchPypi {
    pname = "djangorestframework_gis";
    inherit version;
    sha256 = "f9ab54cf2f737f798fccd1f3b0501377f1053699ca421154cc3fb3edc4856366";
  };

  pyproject = true;

  build-system = [ setuptools ];

  doCheck = false;

  propagatedBuildInputs = [
    djangorestframework
    django-filter
  ];
}
