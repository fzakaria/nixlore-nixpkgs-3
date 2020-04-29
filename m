From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: do not depend on systemd indirectly
Date: Wed, 29 Apr 2020 12:22:02 +0000
Message-ID: <86208.c621167485@nixpkgs.nixlore.dev>
In-Reply-To: <86208@nixpkgs.nixlore.dev>
References: <86208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86208#issuecomment-621167485
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for some reason build times of the kernel regressed enormously. it is stuck `rsync`'ing things in the `postInstall` script for hours and hours.  Not sure if that's due to the dependency change; I would be surprised; but i'll try building the kernel again without my changes and see if this is something I introduced or not...
