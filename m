From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Printers
Date: Tue, 04 Oct 2016 08:52:18 +0000
Message-ID: <13300.c251331352@nixpkgs.nixlore.dev>
In-Reply-To: <13300@nixpkgs.nixlore.dev>
References: <13300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13300#issuecomment-251331352
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can write a small article on this in documentation later, but in a few words things work nicely now. You can turn on `services.printing.enable`, add drivers to `services.printing.drivers` (if I remember the option correctly). CUPS will discover drivers correctly and list them. For Gutenprint there's additional support to be enabled (`services.printing.gutenprint`) so that Gutenprint automatically updates already installed printers to use new version of itself.
