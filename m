From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update systemd oneshot Restart warning on next systemd release
Date: Sat, 18 Jan 2020 03:02:45 +0000
Message-ID: <72515.c575860213@nixpkgs.nixlore.dev>
In-Reply-To: <72515@nixpkgs.nixlore.dev>
References: <72515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72515#issuecomment-575860213
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream change was released as part of systemd `v244`. Right now nixpkgs is still on `v243`: https://github.com/NixOS/nixpkgs/blob/7f2ce879d2058951e579ebf19bb8ea5dfca8fe5f/pkgs/os-specific/linux/systemd/default.nix#L33
