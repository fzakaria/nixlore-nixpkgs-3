From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Modularize the firewall and nixify the rules
Date: Fri, 19 Oct 2018 07:58:06 +0000
Message-ID: <23181.c431278346@nixpkgs.nixlore.dev>
In-Reply-To: <23181@nixpkgs.nixlore.dev>
References: <23181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23181#issuecomment-431278346
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use networkd to create ipvlan devices: https://www.freedesktop.org/software/systemd/man/systemd.netdev.html
