From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Thu, 10 Oct 2019 00:30:22 +0000
Message-ID: <69559.c540266723@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-540266723
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 19.09 was released today I tried switching to that channel off of `unstable` and it fixes the issue for me. It would seem something is different between the two channels. Maybe that helps narrow things down but there is already quite a difference between the two. Nothing jumps out doing a `git diff 19.09 --stat` maybe it would for someone with a bit more knowledge.
