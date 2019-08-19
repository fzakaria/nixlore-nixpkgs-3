From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Mon, 19 Aug 2019 22:19:57 +0000
Message-ID: <66645.r276845162@nixpkgs.nixlore.dev>
In-Reply-To: <66645@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#pullrequestreview-276845162
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
leaf packages

a little concerned whether the easysnmp package needs the net_snmp bin at runtime, but I don't have a good way to verify if thats the case.

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
