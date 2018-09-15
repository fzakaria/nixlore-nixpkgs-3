From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.8 -> 7.2.10, 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 19:44:04 +0000
Message-ID: <46694.c421623653@nixpkgs.nixlore.dev>
In-Reply-To: <46694@nixpkgs.nixlore.dev>
References: <46694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46694#issuecomment-421623653
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I have pushed an update of my commit with a change of intl, please trigger the darwin build (I don't have any darwin systems to test on anyways).

But I don't think that we should backport this to stable until the upstream issue is fixed.
