From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: fix build on darwin
Date: Tue, 18 Jun 2013 06:07:22 +0000
Message-ID: <643.c19592666@nixpkgs.nixlore.dev>
In-Reply-To: <643@nixpkgs.nixlore.dev>
References: <643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/643#issuecomment-19592666
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- When you fix packages for darwin, please change the platforms so the package is also built on darwin by Hydra.
- Sometimes it's more readable to use code like this `stdenv.lib.optionalString stdenv.isDarwin "xyz"`, it's especially useful with indented strings.
