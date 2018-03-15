From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pkgs: some speech-related things
Date: Thu, 15 Mar 2018 07:54:38 +0000
Message-ID: <37068.c373290800@nixpkgs.nixlore.dev>
In-Reply-To: <37068@nixpkgs.nixlore.dev>
References: <37068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37068#issuecomment-373290800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37068&attempt_id=bd8a0e0c-89de-4720-a228-90156489e9f8)

Attempted: eflite, flite, speech-tools

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0
/nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0/bin/make_wagon_desc: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0/bin/est_examples: interpreter directive changed from " /bin/sh -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -eu"
/nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0/bin/est_program: interpreter directive changed from " /bin/sh -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -eu"
/nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0/bin/est_gdb: interpreter directive changed from "/bin/sh -eux" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -eux"
/nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0/bin/resynth: interpreter directive changed from "/bin/sh -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh -eu"
checking for references to /build in /nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0...
/nix/store/i64l98m03xdi5ba0vd02kgggzh9zymxd-eflite-0.4.1
/nix/store/in8j4h4wf00isfypv7kyp7wwc0nkg72y-flite-2.1.0
/nix/store/ak435380g9sw4y95p4jz5fi4dpbgcqil-speech_tools-2.5.0
```
