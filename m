From: "grishy" <grishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-avahi-cname: 2.7.0 -> 3.0.0
Date: Sat, 26 Dec 2026 15:22:25 +0000
Message-ID: <598264.c8096455678@nixpkgs.nixlore.dev>
In-Reply-To: <598264@nixpkgs.nixlore.dev>
References: <598264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598264#issuecomment-8096455678
X-GitHub-Login: grishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tebriel 
Yes, I think the restart policy is worth mentioning under Backward Incompatibilities.
In v3, go-avahi-cname exits when Avahi restarts or the host name changes, so users need a restart policy on top.
