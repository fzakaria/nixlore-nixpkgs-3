From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinc service: host names from /etc/hosts don't work when chroot is used
Date: Thu, 03 Dec 2020 16:42:32 +0000
Message-ID: <23853.c738128481@nixpkgs.nixlore.dev>
In-Reply-To: <23853@nixpkgs.nixlore.dev>
References: <23853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23853#issuecomment-738128481
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still very important for me

Apparently normal DNS doesn't work either in chroots, e.g. it cannot resolve `myhost.example.com`.
