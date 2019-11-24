From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: init at 1.5.60
Date: Sun, 24 Nov 2019 11:09:29 +0000
Message-ID: <71404.c557878388@nixpkgs.nixlore.dev>
In-Reply-To: <71404@nixpkgs.nixlore.dev>
References: <71404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71404#issuecomment-557878388
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gtk3` and `wrapGAppsHook` as *buildInputs* should solve the file selection issue.

Also the desktop file should be changed to just exec `balena-etcher-electron` instead of `/opt/balenaEtcher/balena-etcher-electron` which does not exist.
