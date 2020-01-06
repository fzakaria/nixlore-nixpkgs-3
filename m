From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=F0=9F=8F=97=EF=B8=8F_=E2=9A=A0=EF=B8=8F_Hydra_database_mainten?= =?utf-8?q?ance_will_stop_builds_on_2020-01-07.?=
Date: Mon, 06 Jan 2020 23:46:18 +0000
Message-ID: <77152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77152
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The infrastructure team will be replacing Hydra's database server tomorrow (2020-01-07.) This upgrade will be to a much faster host with faster disks and more RAM. All good things for a database server!

As mentioned in #76106, Hydra's database server is [running out of disk space](https://status.nixos.org/prometheus/graph?g0.range_input=11w&g0.expr=node_filesystem_avail_bytes%7Bmountpoint%3D%22%2Fdata%22%2Cinstance%3D%22chef%3A9100%22%7D&g0.tab=0):

![image](https://user-images.githubusercontent.com/76716/71851067-abe5fb80-30a3-11ea-9180-060a97d1e829.png)

The down time will likely begin in [America/New_York's morning](https://everytimezone.com/s/957d0202), and we don't know how long it will take, but it will be more than a couple hours and hopefully less than 16.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77152
