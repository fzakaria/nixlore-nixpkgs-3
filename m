From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnircm: init at 1.1.1
Date: Sat, 26 Dec 2026 19:39:26 +0000
Message-ID: <607113.rc5062452816@nixpkgs.nixlore.dev>
In-Reply-To: <607113.rc5052189304@nixpkgs.nixlore.dev>
References: <607113@nixpkgs.nixlore.dev> <607113.rc5052189304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607113#discussion_r5062452816
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226193926.SJ2GStlLQEUeKio24D4sxa1OEUJyq9m_OcuV82-R5Hg@z>

> diff --git a/pkgs/by-name/om/omnircm/70-switch.rules b/pkgs/by-name/om/omnircm/70-switch.rules

I think it would make sense to in-line the udev rule instead of vendoring a separate file since it's just one line.
