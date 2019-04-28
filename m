From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Sun, 28 Apr 2019 18:19:30 +0000
Message-ID: <60176.c487403259@nixpkgs.nixlore.dev>
In-Reply-To: <60176@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#issuecomment-487403259
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Things done in the force push
- Dropped `repositories.git` in `mousetweaks`. (https://github.com/NixOS/nixpkgs/pull/60176#discussion_r279205350)
- Squashed commits, commit msg cleanup
- Added hardcode patch for pantheon's gnome-settings-daemon
- `mousetweaks` platforms should be `linux`
