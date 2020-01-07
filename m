From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=8F=97=EF=B8=8F_=E2=9A=A0=EF=B8=8F_Hydra_database_mai?= =?utf-8?q?ntenance_will_stop_builds_on_2020-01-07.?=
Date: Tue, 07 Jan 2020 14:28:02 +0000
Message-ID: <77152.c571609176@nixpkgs.nixlore.dev>
In-Reply-To: <77152@nixpkgs.nixlore.dev>
References: <77152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77152#issuecomment-571609176
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer if you mean uptime, about 17 days: https://status.nixos.org/prometheus/graph?g0.range_input=1h&g0.expr=(time()%20-%20node_boot_time_seconds%7Binstance%3D%22chef%3A9100%22%2Crole%3D%22database%22%7D)%20%2F%20(60%20*%2060%20*%2024)&g0.tab=1

if you mean how long have we had it, it seems 2016-03-08: https://github.com/NixOS/nixos-org-configurations/commit/15f4fd850e5b9ff98dafff5e2e39e1c35023f040#diff-0d35c1f291bb3530413fad1ff7c03b7c
