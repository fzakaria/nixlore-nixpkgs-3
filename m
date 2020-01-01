From: "danielb891" <danielb891@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_zerotierone:_can_no_longer_reach_cloud_based_VM_after_19.03?= =?utf-8?q?=E2=86=9219.09_update?=
Date: Wed, 01 Jan 2020 13:16:15 +0000
Message-ID: <71955.c570052439@nixpkgs.nixlore.dev>
In-Reply-To: <71955@nixpkgs.nixlore.dev>
References: <71955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71955#issuecomment-570052439
X-GitHub-Login: danielb891
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same Issue on a server from https://netcup.de.
I could reproduce the issue multiple times.
"boot.enableContainers = false" fixed it.
