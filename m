From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: make time-sync.target block until initial adjustment with all NTP daemons
Date: Sat, 12 Nov 2022 06:01:49 +0000
Message-ID: <51338.c1312379538@nixpkgs.nixlore.dev>
In-Reply-To: <51338@nixpkgs.nixlore.dev>
References: <51338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51338#issuecomment-1312379538
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant, at least we should add `systemd-time-wait-sync.service` to `systemd.additionalUpstreamSystemUnits`, if not the other changes.
