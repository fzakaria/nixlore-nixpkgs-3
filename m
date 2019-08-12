From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Mon, 12 Aug 2019 18:28:14 +0000
Message-ID: <66338.c520541106@nixpkgs.nixlore.dev>
In-Reply-To: <66338@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#issuecomment-520541106
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now tested the graphical iso.

#### Things done

1. can `sudo -i` on tty
2. can run `sudo systemctl start display-manager` on tty
3. graphical session starts
4. all desktop items launched properly (gparted without password prompt from polkit)
5. can use `sudo` without password in `konsole`

Did the procedure to login via ssh for `root` and `nixos`.
