From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireless device stopped working in NixOS (but works in Ubuntu)
Date: Sun, 12 Nov 2017 02:42:32 +0000
Message-ID: <31548.c343709415@nixpkgs.nixlore.dev>
In-Reply-To: <31548@nixpkgs.nixlore.dev>
References: <31548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31548#issuecomment-343709415
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clearly, Ubuntu uses firmware `10.2.4.70.9` and it works, while NixOS uses firmware `10.2.4.70.63` and it crashes. Could you try reverting 8ba0b7bc3b7a0c359aced533295862e3b92ac9e8? (You can regain WiFi on NixOS with `nixos-rebuild --rollback`.)
