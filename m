From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.django-allauth: 0.38.0 -> 0.39.1
Date: Mon, 06 May 2019 11:07:59 +0000
Message-ID: <60712.c489583524@nixpkgs.nixlore.dev>
In-Reply-To: <60712@nixpkgs.nixlore.dev>
References: <60712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60712#issuecomment-489583524
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, it builds, but tests are disabled and there are no depending packages, so :man_shrugging: 

FWIW when I do enable the tests the failures are few and are the same as I get against the parent commit (`django-allauth` 0.38.0). Non-nixos linux x86_64.
