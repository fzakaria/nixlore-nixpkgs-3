From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 0.13.0 -> 0.14.0
Date: Tue, 17 Oct 2017 16:33:48 +0000
Message-ID: <30493.c337289814@nixpkgs.nixlore.dev>
In-Reply-To: <30493@nixpkgs.nixlore.dev>
References: <30493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30493#issuecomment-337289814
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Graphics card is `Intel Corporation Haswell-ULT Integrated Graphics Controller (rev 09)` I have this in my configuration.nix:
```
      opengl.enable = true;                                                               
      opengl.extraPackages = [ pkgs.vaapiIntel ];
```
