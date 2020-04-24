From: "aiverson" <aiverson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Fri, 24 Apr 2020 23:45:03 +0000
Message-ID: <71554.c619282681@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-619282681
X-GitHub-Login: aiverson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update. Changing the steamvr beta branch from linux_temp to no betas, deleting the steamvr.vrsettings file, reinstalling steamvr, then applying the workaround proposed by m4tsa fixed this problem on my system.
