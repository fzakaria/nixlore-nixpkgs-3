From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akonadi should include MySQL as BuildInput
Date: Sun, 13 Oct 2013 20:35:00 +0000
Message-ID: <1053.c26226405@nixpkgs.nixlore.dev>
In-Reply-To: <1053@nixpkgs.nixlore.dev>
References: <1053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1053#issuecomment-26226405
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, it would be OK to have it only with sqlite by default (against upstream's suggestion), but at least 4.10 doesn't work out of the box as it is set up now in NixOS/nixpkgs.

The minimum what we need to make sure is that it works after you install it ;)
