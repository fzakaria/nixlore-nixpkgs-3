From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: 1.2.0 -> 1.3.0, patch distributor test
Date: Wed, 22 Jan 2020 23:49:42 +0000
Message-ID: <78331.c577440200@nixpkgs.nixlore.dev>
In-Reply-To: <78331@nixpkgs.nixlore.dev>
References: <78331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78331#issuecomment-577440200
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Backported as 49314897be65a5ee8869cfa1eb835c871433ca04.

To properly build this on release-19.09 (which seems to require go 1.13), I pushed a simple fix: a0fedb11078bb52dded54e341a9e9bc0699bd2b1
