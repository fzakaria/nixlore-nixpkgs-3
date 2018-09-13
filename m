From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: 5.53 -> 6.33
Date: Thu, 13 Sep 2018 08:19:02 +0000
Message-ID: <46106.c420923956@nixpkgs.nixlore.dev>
In-Reply-To: <46106@nixpkgs.nixlore.dev>
References: <46106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46106#issuecomment-420923956
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I updated it in a similar vein to the `unclutter-xfixes` module, so now the above configuration is unnecessary; now it can be configured with `psd.enable = true;`, with `resyncTimer` being configurable. The rest of the configuration is not managed by the nixos module, and is done at `$HOME/.config/psd/.psd.conf`; recommend users also install the `profile-sync-daemon` package to run `psd preview` and `psd clean` to access more functionality.
