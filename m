From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for SSL in ocamlPackage.conduit.
Date: Tue, 15 May 2018 15:08:39 +0000
Message-ID: <40552.c389202224@nixpkgs.nixlore.dev>
In-Reply-To: <40552@nixpkgs.nixlore.dev>
References: <40552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40552#issuecomment-389202224
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got confused by the

```nix
if !stdenv.lib.versionAtLeast conduit-lwt.version "1.0"
then conduit-lwt
else

stdenv.mkDerivation rec {
```

preamble. I never manage to read these things. And so I thought that this file was just something older.
