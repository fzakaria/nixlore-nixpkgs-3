From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver.displayManager: lightdm as default
Date: Sat, 30 Jan 2016 12:11:41 +0000
Message-ID: <12690.c177163564@nixpkgs.nixlore.dev>
In-Reply-To: <12690@nixpkgs.nixlore.dev>
References: <12690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12690#issuecomment-177163564
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offtop: if we touch those things anyway, wouldn't it be nice to have `services.xserver.displayManager : enum` instead? Situation with a collection of mutually exclusive flags instead of "choice" feels inelegant for both users (types should tell the story, but they confuse instead) and developers (see that ugly logical expression `...|| !sddm || !gdm || !....`). This is out of scope of this PR, however.
