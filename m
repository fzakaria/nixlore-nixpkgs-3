From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing service: add syncthing-inotify
Date: Fri, 29 Jul 2016 15:13:31 +0000
Message-ID: <17320.c236207666@nixpkgs.nixlore.dev>
In-Reply-To: <17320@nixpkgs.nixlore.dev>
References: <17320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17320#issuecomment-236207666
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Thanks about the `default.target.wants`: I didn't realise `wantedBy = default.target` was forcing it on on every users.
Updated: [syncthing.nix](https://gist.github.com/anonymous/2b99aee6669197b87afcde0d7b7a2c80)
