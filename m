From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timezone service: use /etc/zoneinfo instead of tzinfo directly
Date: Tue, 11 Oct 2016 13:57:29 +0000
Message-ID: <19449.c252924301@nixpkgs.nixlore.dev>
In-Reply-To: <19449@nixpkgs.nixlore.dev>
References: <19449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19449#issuecomment-252924301
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated this to instead only link `/etc/localtime` via `/etc/zoneinfo` (I don't touch environment variables now).
