From: "WhittlesJr" <WhittlesJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Tue, 20 Aug 2019 15:18:56 +0000
Message-ID: <66645.c523063388@nixpkgs.nixlore.dev>
In-Reply-To: <66645@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#issuecomment-523063388
X-GitHub-Login: WhittlesJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, I believe net_snmp is needed at runtime. Does it need to be propagatedBuildInputs instead of buildInputs? My usage of it has been working as written.
