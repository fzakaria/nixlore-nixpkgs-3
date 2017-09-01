From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger: doesn't build
Date: Fri, 01 Sep 2017 03:27:21 +0000
Message-ID: <28812.c326478084@nixpkgs.nixlore.dev>
In-Reply-To: <28812@nixpkgs.nixlore.dev>
References: <28812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28812#issuecomment-326478084
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it doesn't build with boost162 or later in nixpkgs. It seems to be building with boost160, when it finishes, I'll submit a patch pinning the version.
