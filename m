From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swap partition should be encrypted
Date: Sat, 23 Jul 2016 12:41:02 +0000
Message-ID: <8277.c234716206@nixpkgs.nixlore.dev>
In-Reply-To: <8277@nixpkgs.nixlore.dev>
References: <8277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8277#issuecomment-234716206
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a `randomEncryption = true` flag that can be applied on swap devices that was added by @abbradar in de8b8b35 but it did not work for me. Will provide more detailed errors soon.
