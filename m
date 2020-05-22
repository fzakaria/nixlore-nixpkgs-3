From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual/abstractions.xml add missing enablePHP = true;
Date: Fri, 22 May 2020 08:42:57 +0000
Message-ID: <88505.c632575200@nixpkgs.nixlore.dev>
In-Reply-To: <88505@nixpkgs.nixlore.dev>
References: <88505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88505#issuecomment-632575200
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the example already demonstrates abstractions sufficiently and we should not be encouraging the use of the `enablePHP` option (`services. phpfpm` should be preferred whenever possible`).
