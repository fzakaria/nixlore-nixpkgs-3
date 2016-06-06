From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typespeed: fix darwin compatibility
Date: Mon, 06 Jun 2016 10:20:08 +0000
Message-ID: <16013.c223920896@nixpkgs.nixlore.dev>
In-Reply-To: <16013@nixpkgs.nixlore.dev>
References: <16013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16013#issuecomment-223920896
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Travis on Linux is _still_ broken from around the time it was last touched by adding the Darwin support. (Looks like `/tmp` is now `noexec` or something). Please investigate.
