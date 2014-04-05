From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wicd ping bug
Date: Sat, 05 Apr 2014 19:14:35 +0000
Message-ID: <1834.c39648053@nixpkgs.nixlore.dev>
In-Reply-To: <1834@nixpkgs.nixlore.dev>
References: <1834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1834#issuecomment-39648053
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy you can try networking section from this configuration https://github.com/jagajaga/my_configs/blob/5ee5ae6db4082cd34d7ac31bdb624451a5106374/nixconfigs/desktop_configuration.nix
And after connecting to wifi-network set google dns (4.4.4.4 and 8.8.8.8) in network preferences. (I'm using this way on arch and it works well)
