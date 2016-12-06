From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_sane_way_to_change_user=E2=80=99s_profile_picture_in_GNO?= =?utf-8?q?ME?=
Date: Tue, 06 Dec 2016 19:43:52 +0000
Message-ID: <20872.c265252019@nixpkgs.nixlore.dev>
In-Reply-To: <20872@nixpkgs.nixlore.dev>
References: <20872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20872#issuecomment-265252019
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it would seem better to do it in `configuration.nix`, right. But on the other hand, profile picture configuration files are in `/var/lib/AccountsService/users/`, so in a mutable location. Perhaps, apart from this mutable location, we could take UX into consideration… One might change profile pictures relatively often.

Also, I think this location is used by lightdm, too?
