From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-unifi-exporter: init at 0.4.0
Date: Fri, 10 Mar 2017 16:37:04 +0000
Message-ID: <23718.c285717584@nixpkgs.nixlore.dev>
In-Reply-To: <23718@nixpkgs.nixlore.dev>
References: <23718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23718#issuecomment-285717584
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I can't say I'd recommend packaging this exporter. It's something I've worked on in my spare time, but it doesn't do a good job of handling anything about UniFi APs, and there are probably more problems with switches and gateways that I haven't discovered yet.

I'm not familiar with NixOS, but I'd recommend that users who are interested just build it themselves.  The "releases" only exist for my own configuration management.
