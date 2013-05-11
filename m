From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Sat, 11 May 2013 11:57:19 +0000
Message-ID: <441.c17758748@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17758748
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this mean that you currently can't activate both KDE and XFCE module? Also, I don't see any assertion which prevents activating udisks and udisks2 at once. As to picking the version, adding  wantsUdisks2 passthru to kdelibs shouldn't be a problem at all.
