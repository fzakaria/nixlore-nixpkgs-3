From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: fix golang support
Date: Thu, 28 Mar 2019 19:33:11 +0000
Message-ID: <57656.c477740366@nixpkgs.nixlore.dev>
In-Reply-To: <57656@nixpkgs.nixlore.dev>
References: <57656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57656#issuecomment-477740366
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs is most likely the biggest user of patchelf, so if there's problems with patchelf, the sooner we use the latest version, the sooner we can fix those problems, if there are any.

On the other hand, we probably wouldn't break anything with this simple patch, so we might as well just merge this.. I'd really like to have a newer version of patchelf though. Am conflicted.
