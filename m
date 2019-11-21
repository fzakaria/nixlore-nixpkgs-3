From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` breaks local module building
Date: Thu, 21 Nov 2019 10:14:05 +0000
Message-ID: <73743.c557015375@nixpkgs.nixlore.dev>
In-Reply-To: <73743@nixpkgs.nixlore.dev>
References: <73743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73743#issuecomment-557015375
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the error in question something like the following?

```
error: in 'toFile': the file 'options.xml' cannot refer to derivation outputs, at /home/dmi/projects/nixpkgs/nixos/lib/make-options-doc/default.nix:89:16
```
