From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Enable work variant firewall with iptables-compat
Date: Sun, 01 Sep 2019 16:55:58 +0000
Message-ID: <66953.c526936004@nixpkgs.nixlore.dev>
In-Reply-To: <66953@nixpkgs.nixlore.dev>
References: <66953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66953#issuecomment-526936004
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated default configuration in the serice fail2ban. Added custom options: banaction, bantime-increment, bantime-increment-config.
The bantime-increment option is for version fail2ban 0.11
@aanderse please review update.
