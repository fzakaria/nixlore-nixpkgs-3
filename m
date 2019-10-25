From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arion: init at 0.1.0.0
Date: Fri, 25 Oct 2019 15:21:47 +0000
Message-ID: <71092.c546397637@nixpkgs.nixlore.dev>
In-Reply-To: <71092@nixpkgs.nixlore.dev>
References: <71092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71092#issuecomment-546397637
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbmusso This looks like a build failure in the python docker [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/docker/default.nix) in docker-compose's closure.

It's probably best to open a Nixpkgs issue and @ mention jonringer there.
