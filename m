From: "lfont" <lfont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btsync crash on startup
Date: Sat, 24 Jan 2015 22:58:31 +0000
Message-ID: <5781.c71341849@nixpkgs.nixlore.dev>
In-Reply-To: <5781@nixpkgs.nixlore.dev>
References: <5781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5781#issuecomment-71341849
X-GitHub-Login: lfont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well,
`btsync` works if it is run with a config file that set a writable path for the _storage_path_ and _pid_file_ properties.
By default it try to write to the nix store and then crash.
