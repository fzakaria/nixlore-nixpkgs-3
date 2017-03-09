From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: install launchd plist on darwin
Date: Thu, 09 Mar 2017 06:31:59 +0000
Message-ID: <23578.c285267440@nixpkgs.nixlore.dev>
In-Reply-To: <23578@nixpkgs.nixlore.dev>
References: <23578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23578#issuecomment-285267440
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 pointed out most packages put plist files in just `$out/Library/LaunchDaemons`, so I switched to that.
