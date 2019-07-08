From: "justinwoo" <justinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix polybarFull
Date: Mon, 08 Jul 2019 12:12:26 +0000
Message-ID: <64441.c509200079@nixpkgs.nixlore.dev>
In-Reply-To: <64441@nixpkgs.nixlore.dev>
References: <64441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64441#issuecomment-509200079
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fix for https://github.com/NixOS/nixpkgs/pull/63193.

I naively thought that the CI caught breakages from newly introduced derivations. I should've run `:b polybarFull` manually
