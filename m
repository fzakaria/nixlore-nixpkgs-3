From: "dlifanov" <dlifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/grafana:_add_provisioning_of_pre-configur?= =?utf-8?q?ed_Grafana_with_dashb=E2=80=A6?=
Date: Tue, 05 Feb 2019 19:38:57 +0000
Message-ID: <54561.c460774812@nixpkgs.nixlore.dev>
In-Reply-To: <54561@nixpkgs.nixlore.dev>
References: <54561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54561#issuecomment-460774812
X-GitHub-Login: dlifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a duplicate to #53874. Also I prefer #53874 since it provides config options for NixOS, so no need to write tons of config in multiline strings.

That one just points to dashboards path. The dashboard will consist of over hundred variables not viable for separate options. Here dashboard changes are under version control and it is deployed with Grafana.
