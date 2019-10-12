From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: Unable to connect, does not connect to Tor network
Date: Sat, 12 Oct 2019 15:33:15 +0000
Message-ID: <71005.c541335473@nixpkgs.nixlore.dev>
In-Reply-To: <71005@nixpkgs.nixlore.dev>
References: <71005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71005#issuecomment-541335473
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce this. Can you try running `TBB_HOME=$(mktemp -d) tor-browser` to rule out the possibility of corrupt/stale profile (this should not happen but still ...).
