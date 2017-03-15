From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulnix: init at 1.2.2
Date: Wed, 15 Mar 2017 10:18:33 +0000
Message-ID: <23863.c286699350@nixpkgs.nixlore.dev>
In-Reply-To: <23863@nixpkgs.nixlore.dev>
References: <23863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23863#issuecomment-286699350
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced most new python packages by packages already present in nixpkgs. Since tests are executed by vulnix, this should be a safe operation. ZODB in nixpkgs can be also upgraded, but I have not done this so far.
