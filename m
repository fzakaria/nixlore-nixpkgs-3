From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Fri, 11 Oct 2019 07:32:55 +0000
Message-ID: <69559.c540950727@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-540950727
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to let you know that I have the very same problem. The list of printers in the printing dialogue turned empty with an update (`nixos-unstable`) at least several weeks ago, probably in August some time (since I do not use my printers very often, I cannot pinpoint exactly when it happened).

My current workaround is to always save stuff as PDF and use `lp` from the command line.
