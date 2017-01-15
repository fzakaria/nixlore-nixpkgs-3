From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kubernetes: 1.4.6 -> 1.5.1
Date: Sun, 15 Jan 2017 12:43:56 +0000
Message-ID: <21125.c272692909@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125#issuecomment-272692909
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moretea well nixos module has support for CNI, issue is that @matejc was unable to make CNI flannel plugin work with flannel service, some routing/firewall issues, have to deploy corrosion setup to see their config
