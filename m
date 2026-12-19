From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtlsdr-{blog,osmocom,librtlsdr}: split into by-name, switch from rev to tag, use finalAttrs, use strictDeps and structuredAttrs
Date: Sat, 19 Dec 2026 20:18:12 +0000
Message-ID: <604705.c7874036298@nixpkgs.nixlore.dev>
In-Reply-To: <604705@nixpkgs.nixlore.dev>
References: <604705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604705#issuecomment-7874036298
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da15397`](https://github.com/Defelo/nixpkgs-review-gha/commit/da15397d9486a3df1eb6943135827a63bad7a414))

Command: `nixpkgs-review pr 604705 --tests`
Commit: [`9d4df185273ff16763694fa434b846c33a6cdf56`](https://github.com/NixOS/nixpkgs/commit/9d4df185273ff16763694fa434b846c33a6cdf56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d4df185273ff16763694fa434b846c33a6cdf56..pull/604705/head))
Merge: [`6994860574664958206d37ae9ab788bd5dc8c9e6`](https://github.com/NixOS/nixpkgs/commit/6994860574664958206d37ae9ab788bd5dc8c9e6)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/50504923438/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 1 package failed to build:

- rng-tools

  :white_check_mark: 4 tests built:

- python313Packages.soapysdr-with-plugins.tests.pkg-config
- python314Packages.soapysdr-with-plugins.tests.pkg-config
- soapysdr-with-plugins.tests.pkg-config
- stellarium.tests.version

  :white_check_mark: 101 packages built:

- dabtools
- dump1090-fa
- dumphfdl
- abracadabra
- gnss-sdr
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradio
- gqrx
- gqrx-portaudio
- gr-dect2
- guglielmo
- gqrx-gr-audio
- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-gige
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- indi-3rdparty.indi-nightscape
- cubicsdr
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-pentax
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-qsi
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- haskellPackages.rtlsdr
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-full (indilib.tests.indi-full)
- indi-3rdparty.indi-toupbase
- indi-with-drivers
- indilib
- kalibrate-rtl
- kismet
- indi-3rdparty.indi-nut
- indi-full-nonfree
- nrsc5
- python313Packages.pyrtlsdr
- python313Packages.soapysdr-with-plugins
- python314Packages.pyrtlsdr
- python314Packages.soapysdr-with-plugins
- qradiolink
- readsb
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr-librtlsdr
- rtl-sdr-osmocom
- rtl_433
- rtl_fm_streamer
- satdump
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- srsran
- stellarium
- suscan
- svxlink
- kstars
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- trunk-recorder
- urh
- welle-io
- wmbusmeters

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 9 packages failed to build:

- gnss-sdr
- gnuradioPackages.osmosdr
- gnuradioPackages.bladeRF
- gnuradio
- gr-dect2
- rng-tools
- satdump
- qradiolink
- trunk-recorder

  :white_check_mark: 4 tests built:

- python313Packages.soapysdr-with-plugins.tests.pkg-config
- python314Packages.soapysdr-with-plugins.tests.pkg-config
- soapysdr-with-plugins.tests.pkg-config
- stellarium.tests.version

  :white_check_mark: 90 packages built:

- dabtools
- dump1090-fa
- dumphfdl
- cubicsdr
- abracadabra
- gqrx-gr-audio
- gqrx
- guglielmo
- gqrx-portaudio
- indi-3rdparty.indi-aagcloudwatcher-ng
- indi-3rdparty.indi-aok
- indi-3rdparty.indi-apogee
- indi-3rdparty.indi-armadillo-platypus
- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astarbox
- indi-3rdparty.indi-atik
- indi-3rdparty.indi-avalon
- indi-3rdparty.indi-avalonud
- indi-3rdparty.indi-beefocus
- indi-3rdparty.indi-bresserexos2
- indi-3rdparty.indi-celestronaux
- indi-3rdparty.indi-dsi
- indi-3rdparty.indi-duino
- indi-3rdparty.indi-eqmod
- indi-3rdparty.indi-ffmv
- indi-3rdparty.indi-fishcamp
- indi-3rdparty.indi-fli
- indi-3rdparty.indi-gige
- indi-3rdparty.indi-gphoto
- indi-3rdparty.indi-gpio
- indi-3rdparty.indi-gpsnmea
- indi-3rdparty.indi-inovaplx
- indi-3rdparty.indi-limesdr
- indi-3rdparty.indi-maxdomeii
- indi-3rdparty.indi-gpsd
- indi-3rdparty.indi-mi
- indi-3rdparty.indi-nexdome
- haskellPackages.rtlsdr
- indi-3rdparty.indi-nut
- indi-3rdparty.indi-ocs
- indi-3rdparty.indi-orion-ssg3
- indi-3rdparty.indi-playerone
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-mgen
- indi-3rdparty.indi-rolloffino
- indi-3rdparty.indi-rtklib
- indi-3rdparty.indi-sbig
- indi-3rdparty.indi-shelyak
- indi-3rdparty.indi-starbook
- indi-3rdparty.indi-starbook-ten
- indi-3rdparty.indi-svbony
- indi-3rdparty.indi-sx
- indi-3rdparty.indi-talon6
- indi-3rdparty.indi-toupbase
- indi-3rdparty.indi-webcam
- indi-3rdparty.indi-weewx-json
- indi-full (indilib.tests.indi-full)
- indi-3rdparty.indi-qsi
- indi-with-drivers
- indilib
- kalibrate-rtl
- kismet
- indi-3rdparty.indi-nightscape
- indi-full-nonfree
- nrsc5
- python313Packages.pyrtlsdr
- kstars
- python313Packages.soapysdr-with-plugins
- python314Packages.pyrtlsdr
- python314Packages.soapysdr-with-plugins
- readsb
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr-librtlsdr
- rtl-sdr-osmocom
- rtl_433
- rtl_fm_streamer
- sdr-j-fm
- sdrangel
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- srsran
- stellarium
- suscan
- svxlink
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- urh
- wmbusmeters

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :white_check_mark: 3 tests built:

- python313Packages.soapysdr-with-plugins.tests.pkg-config
- python314Packages.soapysdr-with-plugins.tests.pkg-config
- soapysdr-with-plugins.tests.pkg-config

  :white_check_mark: 28 packages built:

- cubicsdr
- dump1090-fa
- gnuradio
- gnuradioPackages.osmosdr
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- haskellPackages.rtlsdr
- kalibrate-rtl
- python313Packages.pyrtlsdr
- python313Packages.soapysdr-with-plugins
- python314Packages.pyrtlsdr
- python314Packages.soapysdr-with-plugins
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr-librtlsdr
- rtl-sdr-osmocom
- rtl_433
- rtl_fm_streamer
- sdrangel
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- suscan
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- trunk-recorder
- urh
- welle-io
