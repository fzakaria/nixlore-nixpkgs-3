From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 20:06:02 +0000
Message-ID: <22211.c341224580@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341224580
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 what was your reasoning for that? It looks like [you changed](https://github.com/NixOS/nixpkgs/commit/2354e0f05a1c31f850f533643cd2f52a58aace35) both the module and the package and set `dontBuild` so I'm assuming there's something not obvious going on here.
