From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 3.1 is broken on darwin
Date: Wed, 31 Aug 2016 01:15:41 +0000
Message-ID: <18137.c243630520@nixpkgs.nixlore.dev>
In-Reply-To: <18137@nixpkgs.nixlore.dev>
References: <18137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18137#issuecomment-243630520
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I heard from @copumpkin that the issue is likely due to using macOS headers from 10.10, and that his upgrade of stdenv (later this week) should make this fixable.
