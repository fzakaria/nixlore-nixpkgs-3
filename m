From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc service: host names from /etc/hosts don't work when chroot is used
Date: Fri, 07 Apr 2017 09:09:23 +0000
Message-ID: <23853.c292483808@nixpkgs.nixlore.dev>
In-Reply-To: <23853@nixpkgs.nixlore.dev>
References: <23853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23853#issuecomment-292483808
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/triton/triton/commit/da08fa64b3900a084a12744a94e3a552260d6bc9 if you create a patch similar to this it will work.
