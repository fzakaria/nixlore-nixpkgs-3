From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Wed, 28 Feb 2018 15:47:45 +0000
Message-ID: <36127.c369281966@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-369281966
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try this again. I think Borg grabbed your typo :)

@GrahamcOfBorg build linuxPackages_latest.virtualbox linuxPackages_latest.virtualboxGuestAdditions linuxPackages.virtualbox linuxPackages.virtualboxGuestAdditions
@GrahamcOfBorg test virtualbox
