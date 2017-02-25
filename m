From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd lacks crypto module?
Date: Sat, 25 Feb 2017 22:51:41 +0000
Message-ID: <23166.c282518485@nixpkgs.nixlore.dev>
In-Reply-To: <23166@nixpkgs.nixlore.dev>
References: <23166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23166#issuecomment-282518485
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer do you also use something like: `luks.devices = [ { name = "root"; device = "/dev/sda2"; } ];` ? I currently don't have this issue on linux 4.10.
