From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: add NixOS module
Date: Sat, 06 Oct 2018 10:07:12 +0000
Message-ID: <33523.c427562016@nixpkgs.nixlore.dev>
In-Reply-To: <33523@nixpkgs.nixlore.dev>
References: <33523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33523#issuecomment-427562016
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this can be closed IMHO, the actual idea of adding a service which runs weechat in a screen has been implemented and merged to master.
The init script feature this PR provides is implemented on a package-level now, so non-NixOS user profit from that as well.
