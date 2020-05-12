From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lite: init at 1.03
Date: Tue, 12 May 2020 03:02:32 +0000
Message-ID: <87434.c627079497@nixpkgs.nixlore.dev>
In-Reply-To: <87434@nixpkgs.nixlore.dev>
References: <87434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87434#issuecomment-627079497
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built and executed the package on NixOS and MacOS Catalina.

Note that the 1.03 version does not have correct scaling on MacOS. [This comment thread](https://github.com/rxi/lite/issues/46#issuecomment-626792172) in the lite repo indicates that supporting MacOS is probably not within the scope of the rxi/lite repo. Maybe setting `platforms = platforms.linux;` would be advisable until MacOS support is confirmed.
