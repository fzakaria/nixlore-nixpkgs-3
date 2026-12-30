From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{systemd,console}: fix `localectl list-keymaps`
Date: Wed, 30 Dec 2026 11:23:42 +0000
Message-ID: <445146.c8219274670@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146#issuecomment-8219274670
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SYSTEMD_XKB_DIRECTORY was also itself added in https://github.com/NixOS/nixpkgs/commit/c2b2ba8274bb so we are down to just one env var, for `localectl list-keymaps`! It seems 2/3 of this PR got implemented anyway over time 😄
