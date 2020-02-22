From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.3.20 -> 10.3.22
Date: Sat, 22 Feb 2020 20:37:12 +0000
Message-ID: <79350.c589995904@nixpkgs.nixlore.dev>
In-Reply-To: <79350@nixpkgs.nixlore.dev>
References: <79350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79350#issuecomment-589995904
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release fixes [CVE-2020-2574](http://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2020-2574) and so the version bump commit should probably be back ported to `20.03`.
