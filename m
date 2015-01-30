From: "solatis" <solatis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3b misses cdrkit dependency
Date: Fri, 30 Jan 2015 01:12:58 +0000
Message-ID: <6002.c72137158@nixpkgs.nixlore.dev>
In-Reply-To: <6002@nixpkgs.nixlore.dev>
References: <6002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6002#issuecomment-72137158
X-GitHub-Login: solatis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might be missing something, but wouldn't just adding cdrkit as a dependency solve the problem? If you look at this:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/cd-dvd/cdrkit/default.nix#L19

it makes wodin alias to cdrecord, which seems to work just fine in this case.
