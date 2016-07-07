From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Plymouth splash screen
Date: Thu, 07 Jul 2016 11:35:03 +0000
Message-ID: <16763.c231053590@nixpkgs.nixlore.dev>
In-Reply-To: <16763@nixpkgs.nixlore.dev>
References: <16763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16763#issuecomment-231053590
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding style: I should admit that I'm notoriously bad at design, so I could use some help here with colors (`--with--background-color`, `--with-background-start-color-stop`, `--with-background-end-color-stop` -- each accepting HTML-like `0xabcdef` colors) and maybe a different default logo. To test things you can run `sudo plymouthd` and then `sudo plymouth start-splash` from X11 -- it would create a GTK window. To stop -- `sudo plymouth quit`.
