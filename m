From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 13 Mar 2020 01:20:51 +0000
Message-ID: <81626.c598502804@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-598502804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the changelog fetcher for alias detection and linkifying issue/MR refs:

* https://github.com/jtojnar/what-changed/commit/701cfd07a4c3a427562b780a1fbe9adc39a0cce1
* https://github.com/jtojnar/what-changed/commit/000d30670d07b3ff3a9ae1045cdca1251fbda4a5

Discovered aliases in commit names:

* gnome3.libgweather
* gnome3.gnome-menus
* gnome3.gsettings-desktop-schemas

Now finally onto reviewing the changes.
