From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Sun, 16 Feb 2014 17:58:19 +0000
Message-ID: <1455.c35204989@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-35204989
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what concerns the icon cache, aren't you going to load only one icon set and thus one icon cache for several applications? For what concerns gschemas, I would be interested in any benchmark showing the big savings made by having a single gschemas rather than more gschemas. Considering applications do many more heavy things rather than simply loading a 568 bytes file, I'm wondering if it's worth it losing local state for global state in this case.
There is surely a reason to have a unique file, but is it that worth to lose local state?
