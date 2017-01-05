From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Install/remove software
Date: Thu, 05 Jan 2017 19:16:00 +0000
Message-ID: <13188.c270731446@nixpkgs.nixlore.dev>
In-Reply-To: <13188@nixpkgs.nixlore.dev>
References: <13188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13188#issuecomment-270731446
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of details are missing from the manual compared to the wiki entry. Is there any attempt to cover the finer aspects of nix store mangling and information gathering in another section or different kind of manual? It would be a shame if these bits and pieces would be lost again. Especially a detailed overall picture is missing that connects the dots. E.g. what the special `/run/current-system/sw` garbage collector root has to do with finding out which software is currently installed on a nixos system.
