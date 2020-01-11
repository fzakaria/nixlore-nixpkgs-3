From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added `trusted_proxies` setting to nextcloud
Date: Sat, 11 Jan 2020 14:46:25 +0000
Message-ID: <77480.c573322964@nixpkgs.nixlore.dev>
In-Reply-To: <77480@nixpkgs.nixlore.dev>
References: <77480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77480#issuecomment-573322964
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@riotbib thanks! (please note that I decided to modify the commit message to match our convention (which is `<package>/<module>: <message>`) as described in the [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)).

@fpletz do you recall why we still configured trusted domains imperatively, even after #63900? I'm not sure if there was a reason for this while we discussed about that change back then or I simply missed it :sweat_smile:
