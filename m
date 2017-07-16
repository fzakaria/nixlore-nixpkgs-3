From: "AveryLychee" <AveryLychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl privilages lost on update to 17.03.1437.a2c7482319
Date: Sun, 16 Jul 2017 10:16:16 +0000
Message-ID: <27254.c315599472@nixpkgs.nixlore.dev>
In-Reply-To: <27254@nixpkgs.nixlore.dev>
References: <27254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27254#issuecomment-315599472
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the version number is actually `17.03.1437.a2c7482319` (a2 instead of a3). This does actually correspond to a change in `systemd`.

`loginctl` and `loginctl show-seat seat0` are identical to those above, aside from username
