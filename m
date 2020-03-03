From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust2jaqt: make it work again
Date: Tue, 03 Mar 2020 03:50:34 +0000
Message-ID: <81301.c593753273@nixpkgs.nixlore.dev>
In-Reply-To: <81301@nixpkgs.nixlore.dev>
References: <81301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81301#issuecomment-593753273
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest faust release [has a bug](https://github.com/grame-cncm/faust/issues/406), causing it not being able to compile a lot of code.
This fixes that.
