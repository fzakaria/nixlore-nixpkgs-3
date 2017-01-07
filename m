From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: do not use pip to install wheels in buildPythonPackage
Date: Sat, 07 Jan 2017 16:36:38 +0000
Message-ID: <21736.c271094053@nixpkgs.nixlore.dev>
In-Reply-To: <21736@nixpkgs.nixlore.dev>
References: <21736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21736#issuecomment-271094053
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. If you have network access (which you do in a `nix-shell`) then yes, any program can fetch. This is expected and will happen with more programs.
2. How should we install packages? Saying that we shouldn't do a certain thing without further argumentation nor alternatives isn't very constructive.
