From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.12 -> 5.2.14
Date: Tue, 17 Jul 2018 16:40:52 +0000
Message-ID: <43659.c405648137@nixpkgs.nixlore.dev>
In-Reply-To: <43659@nixpkgs.nixlore.dev>
References: <43659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43659#issuecomment-405648137
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg timeouts are a pain (we need faster horses :smile: ), so I built these locally to check:

virtualbox  
linuxPackages.virtualbox
linuxPackages.virtualboxGuestAdditions
linuxPackages_latest.virtualbox
linuxPackages_latest.virtualboxGuestAdditions

LGTM.
