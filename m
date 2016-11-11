From: "dyrnade" <dyrnade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplenote: init at 1.0.6
Date: Fri, 11 Nov 2016 22:35:09 +0000
Message-ID: <20289.c260071538@nixpkgs.nixlore.dev>
In-Reply-To: <20289@nixpkgs.nixlore.dev>
References: <20289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20289#issuecomment-260071538
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox this is the best possible way to install simplenote on nix. I looked at installations on archlinux for couple of electron apps, all of them use deb or similar ways.

Slack installation uses also deb package.
https://github.com/NixOS/nixpkgs/blob/7098404505003887b62cdee10ee74dfa56ead741/pkgs/applications/networking/instant-messengers/slack/default.nix

From instructions here https://github.com/Automattic/simplenote-electron

npm run build doesnt work.
