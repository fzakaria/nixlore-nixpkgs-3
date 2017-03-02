From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logcheck: 1.3.17 -> 1.3.18
Date: Thu, 02 Mar 2017 09:31:00 +0000
Message-ID: <23317.c283602590@nixpkgs.nixlore.dev>
In-Reply-To: <23317@nixpkgs.nixlore.dev>
References: <23317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23317#issuecomment-283602590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The corresponding module seems to be broken: 
`nixos/modules/services/logging/logcheck.nix`

This module also still uses cron instead of systemd timer.
