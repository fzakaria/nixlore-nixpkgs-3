From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add setup-hooks for scons and waf
Date: Wed, 14 Nov 2018 00:45:12 +0000
Message-ID: <50293.c438494685@nixpkgs.nixlore.dev>
In-Reply-To: <50293@nixpkgs.nixlore.dev>
References: <50293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50293#issuecomment-438494685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50293&attempt_id=b1b004fc-c804-469b-a9f7-eaa4c568dece)

Attempted: btanks, gpsd, mongodb, scons, swift-im, swiften, wafHook, wxmupen64plus

Partial log (click to expand)
```
  CXX Swiften/Component/Component.o
  CXX Swiften/Component/ComponentXMLTracer.o
  CXX Swiften/AdHoc/OutgoingAdHocCommandSession.o
  AR Swiften/libSwiften.a
  RANLIB Swiften/libSwiften.a
  LINK Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot0x
  GEN Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot0x.cpp.xml
  CXX Documentation/SwiftenDevelopersGuide/Examples/EchoBot/EchoBot1.o
building of '/nix/store/dag2lbqlckl4z9z2p3z7b3aqkjj82md8-swift-im-4.0.2.drv' timed out after 3600 seconds
error: build of '/nix/store/2spwp3xaf4drd5n2cfrwdk7gg87w57mm-swiften-4.0.2.drv', '/nix/store/a1llj0jx67lal3pfc5gy2zvf006jd088-mongodb-3.4.10.drv', '/nix/store/dag2lbqlckl4z9z2p3z7b3aqkjj82md8-swift-im-4.0.2.drv', '/nix/store/sgfaqz7m7lr2d347khjpwyylhz84ab5f-wxmupen64plus-0.3.drv' failed
```
