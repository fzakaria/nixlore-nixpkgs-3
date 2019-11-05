From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Tue, 05 Nov 2019 23:47:48 +0000
Message-ID: <72860.c550075627@nixpkgs.nixlore.dev>
In-Reply-To: <72860@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#issuecomment-550075627
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to have a function for gnome-desktop-testing-runner too.

I can make it similar to https://github.com/NixOS/nixpkgs/issues/34987#issue-297278624 but maybe `makeGnomeInstalledTest` and have them in one flat file like what I did for flashback
* https://github.com/NixOS/nixpkgs/pull/71212/files#diff-f7f7b8188e959c78a48bd33b4b7723d9R78

(description is `Make NixOS test for gnome-desktop-testing-runner using software`)
