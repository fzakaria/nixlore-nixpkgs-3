From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Sun, 26 Feb 2017 17:37:16 +0000
Message-ID: <23221.c282572418@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282572418
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems like all instances of `unitsToStart` might be replaceable by that, right? `unitsToRestart` and `unitsToReload` would still follow the existing logic.
