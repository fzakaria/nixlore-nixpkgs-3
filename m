From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow the user to set Transmission's home, download, incomplete and settings dirs
Date: Wed, 30 Sep 2015 19:36:43 +0000
Message-ID: <10144.c144516551@nixpkgs.nixlore.dev>
In-Reply-To: <10144@nixpkgs.nixlore.dev>
References: <10144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10144#issuecomment-144516551
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state of the transmission service already allows changing the download and incomplete directories. It fails to assure these directories exist and have the rights permissions.

Changing the download directory is, I would say, the most common changed setting for a bittorrent client.
