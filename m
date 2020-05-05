From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird graphical glitches
Date: Tue, 05 May 2020 11:40:31 +0000
Message-ID: <86212.c624004102@nixpkgs.nixlore.dev>
In-Reply-To: <86212@nixpkgs.nixlore.dev>
References: <86212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-624004102
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marius851000: my guess is that you haven't updated the non-working games to a version built against newer nixpkgs, ideally the same as your system.  (The discourse post shows older mesa versions than 20.x, BTW.)

EDIT: previous post shows how to have use old mesa compiled against your current nixpkgs: https://github.com/NixOS/nixpkgs/issues/86212#issuecomment-621328430
