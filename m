From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocketchat-2.10.5: initial commit
Date: Mon, 07 May 2018 09:36:21 +0000
Message-ID: <39604.c387012733@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604#issuecomment-387012733
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer no but I'm planing to try yarn2nix for another node based app. I guess I could use it here too, I went this elfpatching path because the slack derivation does the same thing, basically copy paste. But I'm not sure if yarn2nix would solve the electron-updater issue here.

https://github.com/RocketChat/Rocket.Chat.Electron/pull/411

Do you have any suggestions on this. If I'm able to get the "about" dialog back, and maybe remove the "Check for updates" button too. Would it be enough. I'm also happy to do it over with yarn2nix, need to learn it sooner or later :)
