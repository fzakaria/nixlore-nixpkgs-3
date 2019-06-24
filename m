From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix bug. Replace networking.enableIntel2200BGFirmware
Date: Mon, 24 Jun 2019 00:33:05 +0000
Message-ID: <63091.c504802592@nixpkgs.nixlore.dev>
In-Reply-To: <63091@nixpkgs.nixlore.dev>
References: <63091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63091#issuecomment-504802592
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

partial fix pushed in https://github.com/NixOS/nixpkgs/commit/8768d1c83afe012ec5a19ff1faa63fd7f560c01f

Don't want to lose the fix for https://github.com/NixOS/nixpkgs/issues/12980. It might be that some of the older firmware is provided but not others in linux-firmware-nonfree??
