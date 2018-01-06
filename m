From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opera does not starts
Date: Sat, 06 Jan 2018 06:05:42 +0000
Message-ID: <33479.c355726256@nixpkgs.nixlore.dev>
In-Reply-To: <33479@nixpkgs.nixlore.dev>
References: <33479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33479#issuecomment-355726256
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I don't have a nix-info command :/

BUt I check these:
nix-env --version: 1.11.16
opera : 48.0.2685.52

I am using Ubuntu 16.04.

Update:
nix-shell -p nix-info --run "nix-info -m" command ouput:

 system: `"x86_64-linux"`
 - host os: `Linux 4.10.0-42-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(user2): `"nixpkgs-18.03pre124071.310ad4345bb"`
 - nixpkgs: `/home/user2/.nix-defexpr/channels/nixpkgs`
