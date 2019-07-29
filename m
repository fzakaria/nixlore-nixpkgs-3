From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redshift-wlroots: init at 1.12
Date: Mon, 29 Jul 2019 10:46:42 +0000
Message-ID: <63926.c515942497@nixpkgs.nixlore.dev>
In-Reply-To: <63926@nixpkgs.nixlore.dev>
References: <63926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63926#issuecomment-515942497
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is wayland support even added upstream?

no, see https://github.com/jonls/redshift/issues/55

> If not, I don't think we should create a new package just for this feature.
It would be better to wait for the upstream maintainer to merge the change and
make a release.

It's not exactly a feature, but a completely different backend, https://github.com/jonls/redshift/pull/663 is open since september 2018, there seems to be no movement upstream and it's the only way to keep my eyes sane on wayland in the meantime. Although if it isn't worth a new package that's fine since I'm using my fork anyway.
