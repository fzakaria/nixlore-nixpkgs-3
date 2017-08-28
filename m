From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zero Hydra Failures for 17.09
Date: Mon, 28 Aug 2017 18:51:55 +0000
Message-ID: <28643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28643
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have ~170 failing jobs on hydra:
https://hydra.nixos.org/jobset/nixos/trunk-combined

We're hoping for a big effort from all contributors and maintainers to get this down to zero for the release at the end of September.

@fpletz and I will be updating this issue with further information continuously.

Off we go on a sprint to making 17.09 the best release possible!
Getting latest evaluation for http://hydra.nixos.org/jobset/nixos/release-17.09
Parsing evaluation https://hydra.nixos.org/eval/1395311
- [ ] [nixos.tests.cjdns.i686-linux](https://hydra.nixos.org/build/61678751)
- [ ] [nixos.tests.ec2-config](https://hydra.nixos.org/build/61686363)
- [ ] [nixos.tests.gnome3-gdm.i686-linux](https://hydra.nixos.org/build/61677748)
- [ ] [nixos.tests.gnome3-gdm.x86_64-linux](https://hydra.nixos.org/build/61681871)
  - maintainers: @lethalman
- [ ] [nixos.tests.hibernate.i686-linux](https://hydra.nixos.org/build/61681012)
- [ ] [nixos.tests.networking.networkd.macvlan.i686-linux](https://hydra.nixos.org/build/61678429)
- [ ] [nixos.tests.networking.networkd.macvlan.x86_64-linux](https://hydra.nixos.org/build/61676902)
  - maintainers: @wkennington
- [ ] [nixos.tests.pam-oath-login.i686-linux](https://hydra.nixos.org/build/61680388)
- [ ] [nixos.tests.pam-oath-login.x86_64-linux](https://hydra.nixos.org/build/61682286)
- [ ] [nixos.tests.pgjwt.i686-linux](https://hydra.nixos.org/build/61677795)
- [ ] [nixos.tests.pgjwt.x86_64-linux](https://hydra.nixos.org/build/61682165)
  - maintainers: @spinus
- [ ] [nixos.tests.radicale.i686-linux](https://hydra.nixos.org/build/61682349)
- [ ] [nixos.tests.radicale.x86_64-linux](https://hydra.nixos.org/build/61678965)
  - maintainers: @aneeshusa, @infinisil
- [ ] [nixpkgs.altcoins.ethrun.x86_64-linux](https://hydra.nixos.org/build/61677132)
  - maintainers: @dbrock
- [ ] [nixpkgs.altcoins.hivemind.x86_64-linux](https://hydra.nixos.org/build/61680263)
  - maintainers: @canndrew
- [ ] [nixpkgs.altcoins.hivemindd.x86_64-linux](https://hydra.nixos.org/build/61650693)
  - maintainers: @canndrew
- [ ] [nixpkgs.amtterm.x86_64-linux](https://hydra.nixos.org/build/61461315)
  - maintainers: @ehmry
- [ ] [nixpkgs.casperjs.x86_64-linux](https://hydra.nixos.org/build/61678729)
  - maintainers: @bluescreen303
- [ ] [nixpkgs.darwin.opencflite.x86_64-linux](https://hydra.nixos.org/build/61455956)
- [ ] [nixpkgs.darwin.swift-corefoundation.x86_64-linux](https://hydra.nixos.org/build/61460054)
- [ ] [nixpkgs.emulationstation.x86_64-linux](https://hydra.nixos.org/build/61676816)
  - maintainers: @edwtjo
- [ ] [nixpkgs.envoy.x86_64-linux](https://hydra.nixos.org/build/61680590)
  - maintainers: @cstrahan
- [ ] [nixpkgs.ethrun.x86_64-linux](https://hydra.nixos.org/build/61681678)
  - maintainers: @dbrock
- [ ] [nixpkgs.fakenes.x86_64-linux](https://hydra.nixos.org/build/61680262)
- [ ] [nixpkgs.fenics.x86_64-linux](https://hydra.nixos.org/build/61680411)
- [ ] [nixpkgs.firebirdSuper.x86_64-linux](https://hydra.nixos.org/build/61466750)
  - maintainers: @marcweber
- [ ] [nixpkgs.flite.x86_64-linux](https://hydra.nixos.org/build/61455859)
- [ ] [nixpkgs.freebayes.x86_64-linux](https://hydra.nixos.org/build/61679395)
  - maintainers: @jdagilliland
- [ ] [nixpkgs.gcsfuse.x86_64-linux](https://hydra.nixos.org/build/61634789)
  - maintainers: @ehmry, @lethalman
- [ ] [nixpkgs.giv.x86_64-linux](https://hydra.nixos.org/build/61679331)
  - maintainers: @viric
- [ ] [nixpkgs.gmsh.x86_64-linux](https://hydra.nixos.org/build/61681073)
- [ ] [nixpkgs.gnaural.x86_64-linux](https://hydra.nixos.org/build/61680874)
  - maintainers: @ehmry
- [ ] [nixpkgs.gplates.x86_64-linux](https://hydra.nixos.org/build/61677710)
- [ ] [nixpkgs.grass.x86_64-linux](https://hydra.nixos.org/build/61679468)
- [ ] [nixpkgs.guile-xcb.x86_64-linux](https://hydra.nixos.org/build/61468836)
- [ ] [nixpkgs.guile_lib.x86_64-linux](https://hydra.nixos.org/build/61469403)
- [ ] [nixpkgs.haskellPackages.gore-and-ash-async.x86_64-linux](https://hydra.nixos.org/build/61469795)
- [ ] [nixpkgs.haskellPackages.rocksdb-haskell.x86_64-linux](https://hydra.nixos.org/build/61677254)
- [ ] [nixpkgs.helmholtz.x86_64-linux](https://hydra.nixos.org/build/61682027)
  - maintainers: @magnetophon
- [ ] [nixpkgs.hplip_3_15_9.x86_64-linux](https://hydra.nixos.org/build/61680177)
  - maintainers: @jgeerds, @nckx
- [ ] [nixpkgs.ibus-engines.anthy.x86_64-linux](https://hydra.nixos.org/build/61677024)
  - maintainers: @gebner, @ericsagnes
- [ ] [nixpkgs.ibus-engines.hangul.x86_64-linux](https://hydra.nixos.org/build/61681171)
  - maintainers: @ericsagnes
- [ ] [nixpkgs.julia-git.x86_64-linux](https://hydra.nixos.org/build/61677459)
  - maintainers: @7c6f434c
- [ ] [nixpkgs.kodiPlain.x86_64-linux](https://hydra.nixos.org/build/61679885)
  - maintainers: @domenkozar, @titanous, @edwtjo
- [ ] [nixpkgs.libsingular.x86_64-linux](https://hydra.nixos.org/build/61455215)
  - maintainers: @7c6f434c
- [ ] [nixpkgs.linuxPackages_4_13.openafsClient.x86_64-linux](https://hydra.nixos.org/build/61559047)
  - maintainers: @z77z
- [ ] [nixpkgs.linuxPackages_hardened.openafsClient.x86_64-linux](https://hydra.nixos.org/build/61559286)
  - maintainers: @z77z
- [ ] [nixpkgs.linuxPackages_latest.openafsClient.x86_64-linux](https://hydra.nixos.org/build/61559115)
  - maintainers: @z77z
- [ ] [nixpkgs.linuxPackages_latest_xen_dom0.openafsClient.x86_64-linux](https://hydra.nixos.org/build/61559167)
  - maintainers: @z77z
- [ ] [nixpkgs.lispPackages.pgloader.x86_64-linux](https://hydra.nixos.org/build/61467942)
- [ ] [nixpkgs.luajitPackages.cjson.x86_64-linux](https://hydra.nixos.org/build/61461536)
- [ ] [nixpkgs.luajitPackages.luaexpat.x86_64-linux](https://hydra.nixos.org/build/61458674)
  - maintainers: @flosse
- [ ] [nixpkgs.luajitPackages.luazip.x86_64-linux](https://hydra.nixos.org/build/61472440)
- [ ] [nixpkgs.meshlab.x86_64-linux](https://hydra.nixos.org/build/61678934)
  - maintainers: @viric
- [ ] [nixpkgs.mesos.x86_64-linux](https://hydra.nixos.org/build/61678387)
  - maintainers: @cstrahan, @kevincox, @offline
- [ ] [nixpkgs.natron.x86_64-linux](https://hydra.nixos.org/build/61679747)
  - maintainers: @puffnfresh
- [ ] [nixpkgs.nix-exec.x86_64-linux](https://hydra.nixos.org/build/61681349)
- [ ] [nixpkgs.odamex.x86_64-linux](https://hydra.nixos.org/build/61676876)
  - maintainers: @MP2E
- [ ] [nixpkgs.opencascade.x86_64-linux](https://hydra.nixos.org/build/61679393)
  - maintainers: @viric
- [ ] [nixpkgs.opencascade_6_5.x86_64-linux](https://hydra.nixos.org/build/61678184)
  - maintainers: @viric
- [ ] [nixpkgs.openmodelica.x86_64-linux](https://hydra.nixos.org/build/61676827)
  - maintainers: @smironov
- [ ] [nixpkgs.openrw.x86_64-linux](https://hydra.nixos.org/build/61677118)
  - maintainers: @kragniz
- [ ] [nixpkgs.ori.x86_64-linux](https://hydra.nixos.org/build/61678264)
- [ ] [nixpkgs.pjsip.x86_64-linux](https://hydra.nixos.org/build/61464384)
  - maintainers: @viric
- [ ] [nixpkgs.purePackages.gen.x86_64-linux](https://hydra.nixos.org/build/61680359)
  - maintainers: @asppsa
- [ ] [nixpkgs.python27Packages.bokeh.x86_64-linux](https://hydra.nixos.org/build/61681388)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python27Packages.flake8-future-import.x86_64-linux](https://hydra.nixos.org/build/61681630)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python27Packages.graph-tool.x86_64-linux](https://hydra.nixos.org/build/61680062)
- [ ] [nixpkgs.python27Packages.libagent.x86_64-linux](https://hydra.nixos.org/build/61648043)
  - maintainers: @np, @chaoflow
- [ ] [nixpkgs.python27Packages.libnacl.x86_64-linux](https://hydra.nixos.org/build/61461121)
  - maintainers: @xvapx, @chaoflow
- [ ] [nixpkgs.python27Packages.locustio.x86_64-linux](https://hydra.nixos.org/build/61457289)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python27Packages.marionette-harness.x86_64-linux](https://hydra.nixos.org/build/61465149)
  - maintainers: @7c6f434c, @chaoflow
- [ ] [nixpkgs.python27Packages.pycapnp.x86_64-linux](https://hydra.nixos.org/build/61470692)
  - maintainers: @cstrahan, @chaoflow
- [ ] [nixpkgs.python27Packages.pywbem.x86_64-linux](https://hydra.nixos.org/build/61455800)
  - maintainers: @peterhoeg, @chaoflow
- [ ] [nixpkgs.python27Packages.ws4py.x86_64-linux](https://hydra.nixos.org/build/61460691)
  - maintainers: @rickynils, @chaoflow
- [ ] [nixpkgs.python27Packages.xarray.x86_64-linux](https://hydra.nixos.org/build/61679757)
  - maintainers: @fridh, @chaoflow
- [ ] [nixpkgs.python36Packages.fedora_cert.x86_64-linux](https://hydra.nixos.org/build/61469018)
  - maintainers: @mornfall, @chaoflow
- [ ] [nixpkgs.python36Packages.hvac.x86_64-linux](https://hydra.nixos.org/build/61472577)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.internetarchive.x86_64-linux](https://hydra.nixos.org/build/61472902)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.lightblue.x86_64-linux](https://hydra.nixos.org/build/61678345)
  - maintainers: @leenaars, @chaoflow
- [ ] [nixpkgs.python36Packages.locustio.x86_64-linux](https://hydra.nixos.org/build/61461873)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.logster.x86_64-linux](https://hydra.nixos.org/build/61462788)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.ltc_scrypt.x86_64-linux](https://hydra.nixos.org/build/61460222)
  - maintainers: @asymmetric, @chaoflow
- [ ] [nixpkgs.python36Packages.mox3.x86_64-linux](https://hydra.nixos.org/build/61462605)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.nose-selecttests.x86_64-linux](https://hydra.nixos.org/build/61456567)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.packet-python.x86_64-linux](https://hydra.nixos.org/build/61462338)
  - maintainers: @dipinhora, @chaoflow
- [ ] [nixpkgs.python36Packages.paypalrestsdk.x86_64-linux](https://hydra.nixos.org/build/61455404)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.pushbullet.x86_64-linux](https://hydra.nixos.org/build/61463393)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.pyalgotrade.x86_64-linux](https://hydra.nixos.org/build/61457387)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.pyblock.x86_64-linux](https://hydra.nixos.org/build/61649027)
- [ ] [nixpkgs.python36Packages.pyechonest.x86_64-linux](https://hydra.nixos.org/build/61463371)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.pymacaroons-pynacl.x86_64-linux](https://hydra.nixos.org/build/61464468)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.pyscss.x86_64-linux](https://hydra.nixos.org/build/61461271)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.python-gnupg.x86_64-linux](https://hydra.nixos.org/build/61682302)
  - maintainers: @copumpkin, @chaoflow
- [ ] [nixpkgs.python36Packages.pywbem.x86_64-linux](https://hydra.nixos.org/build/61470237)
  - maintainers: @peterhoeg, @chaoflow
- [ ] [nixpkgs.python36Packages.rtslib_fb.x86_64-linux](https://hydra.nixos.org/build/61464472)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.tablib.x86_64-linux](https://hydra.nixos.org/build/61458071)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.tmdb3.x86_64-linux](https://hydra.nixos.org/build/61468017)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.tunigo.x86_64-linux](https://hydra.nixos.org/build/61471413)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.virtual-display.x86_64-linux](https://hydra.nixos.org/build/61454724)
  - maintainers: @layus, @chaoflow
- [ ] [nixpkgs.python36Packages.wp_export_parser.x86_64-linux](https://hydra.nixos.org/build/61469725)
  - maintainers: @chaoflow
- [ ] [nixpkgs.python36Packages.xarray.x86_64-linux](https://hydra.nixos.org/build/61678821)
  - maintainers: @fridh, @chaoflow
- [ ] [nixpkgs.python36Packages.zope_copy.x86_64-linux](https://hydra.nixos.org/build/61462685)
  - maintainers: @domenkozar, @chaoflow
- [ ] [nixpkgs.qpid-cpp.x86_64-linux](https://hydra.nixos.org/build/61676821)
  - maintainers: @cpages
- [ ] [nixpkgs.qxt.x86_64-linux](https://hydra.nixos.org/build/61681592)
  - maintainers: @forkk
- [ ] [nixpkgs.rustBeta.rustc.x86_64-linux](https://hydra.nixos.org/build/61679638)
  - maintainers: @madjar, @cstrahan, @wizeman, @globin, @havvy, @wkennington
- [ ] [nixpkgs.rustNightly.rustc.x86_64-linux](https://hydra.nixos.org/build/61681983)
  - maintainers: @madjar, @cstrahan, @wizeman, @globin, @havvy, @wkennington
- [ ] [nixpkgs.shotcut.x86_64-linux](https://hydra.nixos.org/build/61679564)
  - maintainers: @goibhniu
- [ ] [nixpkgs.singular.x86_64-linux](https://hydra.nixos.org/build/61462169)
  - maintainers: @7c6f434c
- [ ] [nixpkgs.spring.x86_64-linux](https://hydra.nixos.org/build/61681842)
  - maintainers: @phreedom, @qknight, @domenkozar
- [ ] [nixpkgs.swift.x86_64-linux](https://hydra.nixos.org/build/61679484)
  - maintainers: @jb55, @dtzWill
- [ ] [nixpkgs.tokei.x86_64-linux](https://hydra.nixos.org/build/61678564)
  - maintainers: @gebner
- [ ] [nixpkgs.torchPackages.lua-cjson.x86_64-linux](https://hydra.nixos.org/build/61461032)
- [ ] [nixpkgs.torchPackages.luaffifb.x86_64-linux](https://hydra.nixos.org/build/61467644)
- [ ] [nixpkgs.torchPackages.unsup.x86_64-linux](https://hydra.nixos.org/build/61680680)
- [ ] [nixpkgs.trackballs.x86_64-linux](https://hydra.nixos.org/build/61676867)
- [ ] [nixpkgs.vivaldi-ffmpeg-codecs.x86_64-linux](https://hydra.nixos.org/build/61681389)
  - maintainers: @lluchs
- [ ] [nixpkgs.xbmcPlain.x86_64-linux](https://hydra.nixos.org/build/61677516)
  - maintainers: @domenkozar, @titanous, @edwtjo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28643
