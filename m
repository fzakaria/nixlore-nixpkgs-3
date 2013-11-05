From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add GNU Screen program module
Date: Tue, 05 Nov 2013 12:06:43 +0000
Message-ID: <1168.c27767543@nixpkgs.nixlore.dev>
In-Reply-To: <1168@nixpkgs.nixlore.dev>
References: <1168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1168#issuecomment-27767543
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've wrote it because I wanted to share a config across my machines and I found the nixos/.../programs/bash.nix first. I didn't know about
environment.etc."filename".text
at the moment of making the decision (not always read manuals first)). I agree that it is not the shortest way and I think it is OK if the module will be removed. Still, I think Peter's idea regarding default screen settings is good because screen's builtin defaults are too hardcore. IMHO, most of Screen users define 'hardstatus' and 'defutf8' options.
