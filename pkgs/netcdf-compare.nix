{
  buildPythonPackage,
  netcdf4,
  numpy,
  setuptools,
}:

with builtins;

buildPythonPackage {
  pname = "netcdf-compare";
  version = "0-unstable-2025-01-24";
  pyproject = true;

  src = fetchGit {
    url = "https://github.com/stcorp/netcdf-compare.git";
    rev = "e2c320990ffa69f08e209e7cc41856a28552cc6d";
    ref = "main";
  };

  build-system = [ setuptools ];
  propagatedBuildInputs = [
    netcdf4
    numpy
  ];
}
