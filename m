From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/public-inbox: init
Date: Tue, 02 Jun 2020 21:22:18 +0000
Message-ID: <77450.c637813743@nixpkgs.nixlore.dev>
In-Reply-To: <77450@nixpkgs.nixlore.dev>
References: <77450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77450#issuecomment-637813743
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should add something like `install -D -p ${configFile} $out/.public-inbox/config` in `home` to use admin command without setting `PI_CONFIG`, like: `curl -L http://example.org/lists/archives/$name/$msgid/raw | sudo -u public-inbox public-inbox-learn rm`.
