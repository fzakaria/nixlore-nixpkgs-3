From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba: change options
Date: Sun, 07 Sep 2014 12:58:49 +0000
Message-ID: <3995.c54745967@nixpkgs.nixlore.dev>
In-Reply-To: <3995@nixpkgs.nixlore.dev>
References: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995#issuecomment-54745967
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp, I tried using `services.samba.configFile = pkgs.lib.mkForce pkgs.writeText "smb.conf" "some content"` (with and without mkForce). Neither have any effect on /etc/samba/smb.conf.
