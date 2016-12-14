From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure NTP server via DHCP
Date: Wed, 14 Dec 2016 23:27:42 +0000
Message-ID: <7542.c267189432@nixpkgs.nixlore.dev>
In-Reply-To: <7542@nixpkgs.nixlore.dev>
References: <7542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7542#issuecomment-267189432
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose in this pull request to use timesyncd by default: https://github.com/NixOS/nixpkgs/pull/21160
this means that networkd is missing to make it complete.
