From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 1.3.3 -> 2016.12
Date: Sat, 15 Jul 2017 18:05:19 +0000
Message-ID: <26680.c315551713@nixpkgs.nixlore.dev>
In-Reply-To: <26680@nixpkgs.nixlore.dev>
References: <26680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26680#issuecomment-315551713
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2: I get the following error when I try to `nix-build` this:

```
RPATH of binary /nix/store/rhp66hl8ws6zis2ph6qyfpigfvzsbbhs-meshlab-2016.12/opt/meshlab/libcommon.so.1.0.0 contains a forbidden reference to /tmp/nix-build-meshlab-2016.12.drv-0
```
