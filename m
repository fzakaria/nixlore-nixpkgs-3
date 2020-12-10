From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 200 nixos-containers
Date: Thu, 10 Dec 2020 09:18:50 +0000
Message-ID: <67970.c742392092@nixpkgs.nixlore.dev>
In-Reply-To: <67970@nixpkgs.nixlore.dev>
References: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970#issuecomment-742392092
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @davidak i'm cleaning up some systemd issues in nixpkgs. At this point I do not see something actionable here per se (except experimenting with dbus-broker which is a noble goal on its own but might be something that would have its own standalone ticket) and we reached our goal of 200 containers =)

Do you want to document your tweaks in the documentation for other people who want to run many systemd-nspawn containers?
