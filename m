From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python fix 9 broken packages
Date: Wed, 31 Jul 2019 09:23:18 +0000
Message-ID: <65023.c516770838@nixpkgs.nixlore.dev>
In-Reply-To: <65023@nixpkgs.nixlore.dev>
References: <65023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65023#issuecomment-516770838
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 

> We cannot have multiple versions of the same package in python-packages.nix because that leads to collisions when using them together.

Isn't it somehow [already the case](https://github.com/NixOS/nixpkgs/blob/f3282c8d1e0ce6ba5d9f6aeddcfad51d879c7a4a/pkgs/development/python-modules/poetry/jsonschema.nix) ?

(I'm not quite sure about what I say, I'm pretty much a nix newbie)
