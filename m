From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Sun, 10 Mar 2019 18:52:32 +0000
Message-ID: <44213.c471333003@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-471333003
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will be travelling very soon and cannot prepare the change for at least a month.

re: stdenv, the sandbox is not enabled everywhere; I noticed it was off by default on macOS and while it could be enabled on 10.13, it was broken on 10.14 when I last checked.
