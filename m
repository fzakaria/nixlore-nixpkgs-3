From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-table: 1.9.11 -> 1.9.14
Date: Sat, 01 Oct 2016 10:28:40 +0000
Message-ID: <19116.c250905147@nixpkgs.nixlore.dev>
In-Reply-To: <19116@nixpkgs.nixlore.dev>
References: <19116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19116#issuecomment-250905147
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchFromGitHub` is better suited for GitHub repositories as it automatically set `meta.url` and `meta.homepage` and is usually faster as it is using `fetchzip` underneath.
It also behave in more [expected manner](https://github.com/NixOS/nixpkgs/issues/16645#issuecomment-229971668) with version changes.
