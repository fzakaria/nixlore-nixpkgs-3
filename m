From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb: 1.4.1 -> 1.6.3
Date: Sun, 23 Sep 2018 10:00:36 +0000
Message-ID: <47186.c423804968@nixpkgs.nixlore.dev>
In-Reply-To: <47186@nixpkgs.nixlore.dev>
References: <47186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47186#issuecomment-423804968
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if InfluxDB can be bumped just like this, or if both versions 1.4.1 and 1.6.3 should be made available ...

@c0deaddict  we generally try to keep only the latest version of a package in nixgpks, unless there's a specific reason to keep older versions, like other packages depending on them. In this case it's fine to bump.
