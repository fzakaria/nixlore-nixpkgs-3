From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes-up: add missing default adwaita-icon-theme
Date: Sun, 09 Jun 2019 18:56:16 +0000
Message-ID: <62879.c500236295@nixpkgs.nixlore.dev>
In-Reply-To: <62879@nixpkgs.nixlore.dev>
References: <62879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62879#issuecomment-500236295
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this is an elementary application I'd think `elementary-icon-theme` would make more sense to add here.
> 
> But what's most likely the reason why this application look incorrect in KDE is that you need to install an icon theme and then configure KDE for gtk applications appropriately. See [#43150 (comment)](https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450060363) for more discussion on this topic.

I will update it to use `elementary-icon-theme`. With regards to the KDE settings - the thing is that I am using default Gtk settings that comes with latest KDE (Breeze setup) untouched. So, in that case I would assume it might make sense to package `notes-up` with default icon theme dependency. What do you think?
