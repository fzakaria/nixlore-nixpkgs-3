From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Konqueror location bar does not work
Date: Sun, 03 Jul 2016 12:36:53 +0000
Message-ID: <9645.c230151355@nixpkgs.nixlore.dev>
In-Reply-To: <9645@nixpkgs.nixlore.dev>
References: <9645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9645#issuecomment-230151355
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the problem with kde4 baseapps on master when I don't have kde4 enabled system-wide. In that case it's probably missing some KIO or other plugin, but I don't think we ever had that with kde4.
