From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce Elm closure
Date: Sun, 26 Nov 2017 21:25:33 +0000
Message-ID: <15800.c347039627@nixpkgs.nixlore.dev>
In-Reply-To: <15800@nixpkgs.nixlore.dev>
References: <15800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15800#issuecomment-347039627
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elm 0.19 should have been released a long time ago.

Once https://github.com/NixOS/nixpkgs/issues/32082 is done, we can really just do `enableSharedExecutables = false;` as I intended a year and a half ago.
