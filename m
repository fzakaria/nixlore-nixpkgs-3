From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Security] 16.03 ntpd vulnerable
Date: Tue, 12 Jul 2016 21:18:47 +0000
Message-ID: <16892.c232184709@nixpkgs.nixlore.dev>
In-Reply-To: <16892@nixpkgs.nixlore.dev>
References: <16892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16892#issuecomment-232184709
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm timesyncd doesn't appear to work in NixOS 16.03:

`systemd-timedated[26384]: Failed to determine whether NTP is enabled: Too many levels of symbolic links`
