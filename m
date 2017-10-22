From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma: Experimental Wayland support
Date: Sun, 22 Oct 2017 16:51:04 +0000
Message-ID: <30610.c338491814@nixpkgs.nixlore.dev>
In-Reply-To: <30610@nixpkgs.nixlore.dev>
References: <30610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30610#issuecomment-338491814
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yoga 2 Pro with intel graphics and the modesetting driver

BTW, remember `modesetting` is an Xorg driver, so that shouldn't have any effect. AFAICT, the KWin compositor uses KMS+Mesa in all cases.
