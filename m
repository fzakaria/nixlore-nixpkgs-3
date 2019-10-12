From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin: Unable to connect, does not connect to Tor network
Date: Sat, 12 Oct 2019 15:49:25 +0000
Message-ID: <71005.c541336842@nixpkgs.nixlore.dev>
In-Reply-To: <71005@nixpkgs.nixlore.dev>
References: <71005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71005#issuecomment-541336842
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This indeed seems to be caused by corrupt state: Deleting `~/.local/share/tor-browser/TorBrowser/` resolved this issue.
Until someone else complains about a similar issue, I assume I'm the only one affected.
