From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Curated package collections, called "channels"
Date: Sun, 17 Feb 2019 08:14:24 +0000
Message-ID: <55924.c464427806@nixpkgs.nixlore.dev>
In-Reply-To: <55924@nixpkgs.nixlore.dev>
References: <55924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55924#issuecomment-464427806
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I have thought for a while that we may need a polished desktop oriented distro built on top of NixOS similar to how Manjaro builds on Arch Linux. Haven’t had time to figure it out but it shouldn’t be much harder than writing a really good NixOS configuration.

It might still be — it includes not only writing a good configuration, but also picking the better one out of alternative options, repeatedly and consistently… It is easier, say, to write a good `nvidia`-based or `nouveau`-based configuration, given some known priorities, than to decide in advance which of these paths to take (better multi-monitor support or less fuss from Chomium?)

Maybe the reason there are such polished spinoffs is that the polished versions compromise desirable technical qualities that always happen to be important to people who work on packaging the core.
