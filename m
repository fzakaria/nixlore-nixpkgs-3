From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mongodb: fix ssl by upgrading 3.4.22 -> 3.4.24
Date: Sun, 08 Mar 2020 18:54:41 +0000
Message-ID: <81027.c596238809@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027#issuecomment-596238809
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @jarjee cherrypicked my fixing commit into his pull request #40082 I am going to close this one.

@erictapen Thanks for your review. Could you address your questions directly at @jarjee in #40082? @Jarjee did most of the work and may be able to answer these questions. I just fixed the last blocking ssl error on darwin for `v3.4`.
