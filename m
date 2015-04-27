From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure NTP server via DHCP
Date: Mon, 27 Apr 2015 06:09:38 +0000
Message-ID: <7542.c96516305@nixpkgs.nixlore.dev>
In-Reply-To: <7542@nixpkgs.nixlore.dev>
References: <7542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7542#issuecomment-96516305
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure this works for openntpd and ntpd. systemd-timesyncd should get it's information from systemd-networkd so it shouldn't be an issue.
