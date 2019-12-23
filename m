From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji-blob-bin: init at 2019-06-14-Emoji-12
Date: Mon, 23 Dec 2019 22:46:54 +0000
Message-ID: <69734.c568598851@nixpkgs.nixlore.dev>
In-Reply-To: <69734@nixpkgs.nixlore.dev>
References: <69734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69734#issuecomment-568598851
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rileyinman While I prefer my PR because it uses sources instead of just fetching the binaries, yours is probably smarter. Our private Hydra often times out trying to build Blobmoji. We don't really get anything building Blobmoji, because I don't see why anything would be overriden (which is the only reason for me to have the package built from source).
