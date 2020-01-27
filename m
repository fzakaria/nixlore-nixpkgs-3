From: "aiverson" <aiverson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Mon, 27 Jan 2020 07:10:39 +0000
Message-ID: <71554.c578618390@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-578618390
X-GitHub-Login: aiverson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem currently exists on my system. I tried the workaround suggested by the previous person involving creating a symbolic link, and it didn't have any effect. I haven't been able to find any system misconfiguration; steamVR Home works perfectly for every feature I have tried, but none of the handful of other games I've tried has successfully launched to the HMD. For example, BeatSaber in steam linux runtime mode fails to launch at all, and in proton mode it launches to the title screen, but displays it on the monitor rather than the HMD, it doesn't accept any input from the controllers, and needs to be force-killed.
