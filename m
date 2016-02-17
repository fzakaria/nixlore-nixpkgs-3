From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .tnix file extension for nix files whose only purpose is to be copied elsewhere?
Date: Wed, 17 Feb 2016 20:04:41 +0000
Message-ID: <8190.c185380240@nixpkgs.nixlore.dev>
In-Reply-To: <8190@nixpkgs.nixlore.dev>
References: <8190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8190#issuecomment-185380240
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disallowing angle brackets in non-`.tnix` files would interfere with systems running packages from multiple sources, where a secondary source would rely on one or more `nixpkgs` packages. An example would be [this](https://github.com/ArchiveTeam/nix) work-in-progress repository.
