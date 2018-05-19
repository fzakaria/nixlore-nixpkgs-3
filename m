From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xsslock: add module
Date: Sat, 19 May 2018 19:28:29 +0000
Message-ID: <40619.c390427105@nixpkgs.nixlore.dev>
In-Reply-To: <40619@nixpkgs.nixlore.dev>
References: <40619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40619#issuecomment-390427105
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji I'm very sorry for this, it seems as the test fails on Hydra: https://hydra.nixos.org/build/74427415
It seems as the assertion that the locker will be activated on standby doesn't work, unfortunately I'm absolutely unsure why this happens, do you have any idea? :sweat_smile:
