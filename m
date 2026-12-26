From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: flit-core 4 related build failures
Date: Sat, 26 Dec 2026 20:33:24 +0000
Message-ID: <607761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607761
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226203324.YJMpcfWcyeG553XR3Iq8mE2Fr--KHyn8wwgRLWARB8M@z>

Most of the failure can be dealt with `pythonRelaxBuildSystem = [ "flit-core" ];` or using `flit-core_3`

- [ ] `apio`
- [ ] `cambrinary`
- [ ] `circus` #607744
- [x] `doitlive` #607507
- [x] `h5glance` #607749
- [ ] `pip-audit`
- [x] `pybugz` #607752
- [ ] `python3Packages.aiohttp-remotes`
- [ ] `python3Packages.aioprocessing`
- [ ] `python3Packages.apeye`
- [ ] `python3Packages.apispec-webframeworks`
- [x] `python3Packages.arviz-plots` #608081
- [ ] `python3Packages.asgineer`
- [ ] `python3Packages.bash-kernel`
- [ ] `python3Packages.bottombar`
- [ ] `python3Packages.castepxbin`
- [ ] `python3Packages.conda-package-streaming`
- [ ] `python3Packages.construct-classes` #607741
- [ ] `python3Packages.deep-chainmap`
- [x] `python3Packages.distrax` https://github.com/NixOS/nixpkgs/pull/608998
- [ ] `python3Packages.django-health-check`
- [ ] `python3Packages.drf-standardized-errors` https://github.com/NixOS/nixpkgs/pull/608357
- [x] `python3Packages.esper` #607427
- [ ] `python3Packages.fhirpy`
- [ ] `python3Packages.flake8-length`
- [ ] `python3Packages.flask-admin` #607917
- [x] `python3Packages.flask-dance` #607230
- [x] `python3Packages.flask-principal` #607175
- [ ] `python3Packages.flask-session` #607713
- [ ] `python3Packages.formbox`
- [ ] `python3Packages.gidgethub`
- [x] `python3Packages.gspread` #607197
- [x] `python3Packages.hid-parser` #607160
- [ ] `python3Packages.ipfshttpclient`
- [ ] `python3Packages.ipwhl`
- [ ] `python3Packages.itemdb`
- [ ] `python3Packages.jupyter-cache`
- [ ] `python3Packages.kantoku`
- [ ] `python3Packages.loca`
- [ ] `python3Packages.marshmallow-oneofschema`
- [ ] `python3Packages.mdformat-admon`
- [ ] `python3Packages.mdformat-footnote` #607625
- [ ] `python3Packages.mdformat-frontmatter`
- [ ] `python3Packages.mdformat-gfm-alerts`
- [ ] `python3Packages.mdformat-myst` #608233
- [ ] `python3Packages.mdformat-simple-breaks`
- [ ] `python3Packages.measurement`
- [ ] `python3Packages.mkdocs-awesome-nav`
- [ ] `python3Packages.mopidyapi`
- [x] `python3Packages.orbax-export` https://github.com/NixOS/nixpkgs/pull/608877
- [ ] `python3Packages.pallets-sphinx-themes`
- [ ] `python3Packages.perfplot` #607755
- [ ] `python3Packages.pkgutil-resolve-name`
- [ ] `python3Packages.pynetdicom`
- [ ] `python3Packages.pypdf2`
- [ ] `python3Packages.pysmarlaapi`
- [ ] `python3Packages.pytest-cid`
- [ ] `python3Packages.pytest-notebook`
- [ ] `python3Packages.qpsolvers`
- [ ] `python3Packages.requests-download`
- [ ] `python3Packages.rich-argparse-plus`
- [ ] `python3Packages.robot-descriptions`
- [ ] `python3Packages.seekpath`
- [ ] `python3Packages.sigstore-protobuf-specs`
- [ ] `python3Packages.skyboxremote`
- [ ] `python3Packages.sphinx-jupyterbook-latex`
- [ ] `python3Packages.sphinx-mdinclude`
- [ ] `python3Packages.sphinx-tippy`
- [ ] `python3Packages.sphinxcontrib-confluencebuilder`
- [ ] `python3Packages.ssdp` #607691
- [ ] `python3Packages.stm32loader`
- [ ] `python3Packages.stringly`
- [x] `python3Packages.svg-py` #608561
- [ ] `python3Packages.taxi`
- [ ] `python3Packages.textblob`
- [ ] `python3Packages.turnt`
- [ ] `python3Packages.tweepy`
- [ ] `python3Packages.ufmt`
- [ ] `python3Packages.undefined`
- [ ] `python3Packages.unique-log-filter`
- [ ] `python3Packages.utitools`
- [ ] `python3Packages.vaa`
- [ ] `python3Packages.validobj`
- [ ] `python3Packages.virtual-glob`
- [x] `python3Packages.webargs` #607756
- [ ] `python3Packages.wikitextparser`
- [ ] `python3Packages.xclim`
- [x] `python3Packages.yeelight` #608777
- [x] `rivalcfg` #607451
- [ ] `spf-engine`
- [ ] `theharvester`
- [ ] `trueseeing`
- [ ] `typstwriter`
- [ ] `user-scanner`
- [ ] `yle-dl`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607761
