From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppCenter for Pantheon desktop with our Flatpak backend
Date: Sun, 29 Aug 2021 00:54:58 +0000
Message-ID: <70214.c907710242@nixpkgs.nixlore.dev>
In-Reply-To: <70214@nixpkgs.nixlore.dev>
References: <70214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70214#issuecomment-907710242
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about the status of appcenter before my last push in #130380, and I am not sure if [the patch](https://github.com/NixOS/nixpkgs/blob/da01cce16d9c8ef64b19d89d58839cb53718f2e3/pkgs/desktops/pantheon/apps/appcenter/flatpak-only.patch) can resolve something (this does not actually clean up *everything* related to packagekit, so maybe not a solution to https://github.com/elementary/appcenter/issues/1076). But I am able to install some apps with the flatpak backend from it now (you can try by adding https://flatpak.elementary.io/repo.flatpakrepo or https://flathub.org/repo/flathub.flatpakrepo).

Update: Just dropped more stuff.

![屏幕截图 2021-08-29 09 11 05](https://user-images.githubusercontent.com/20080233/131234955-7a490b15-2434-4c81-a65f-1e844e8d927c.png)
