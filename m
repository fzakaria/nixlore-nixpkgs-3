From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.datatable: fix darwin build
Date: Wed, 31 Jul 2019 05:11:10 +0000
Message-ID: <65613.c516698167@nixpkgs.nixlore.dev>
In-Reply-To: <65613@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613#issuecomment-516698167
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> keep forgetting that ofBorg doesn't build darwin anymore, darn :(

I believe that's because you need to be a trusted user to trigger darwin builds.
It may be a good idea to submit that at the ofborg repo if you plan on regularly
contributing to the darwin infrastructure in nixpkgs.
