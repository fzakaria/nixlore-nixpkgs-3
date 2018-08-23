From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Thu, 23 Aug 2018 22:05:04 +0000
Message-ID: <44389.c415586091@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-415586091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44389&attempt_id=550bf134-d136-4000-969a-21935f88d6d7)

Attempted: elasticsearchPlugins.discovery-ec2, elasticsearchPlugins.elasticsearch_analysis_lemmagen

The following builds were skipped because they don't evaluate on x86_64-darwin: elasticsearch, elasticsearch6, kibana, logstash

Partial log (click to expand)
```
* java.lang.RuntimePermission getClassLoader
* java.net.SocketPermission * connect,resolve
See http://docs.oracle.com/javase/8/docs/technotes/guides/security/permissions.html
for descriptions of what these permissions allow and the associated risks.
-> Installed discovery-ec2
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/8zq6jzd4jglrfaahli2a4yxfl66p7wy2-elasticsearch-discovery-ec2-18.09pre-git
/nix/store/8zq6jzd4jglrfaahli2a4yxfl66p7wy2-elasticsearch-discovery-ec2-18.09pre-git
/nix/store/bp0lbinr2qc62gn9g0m8xgfg0f8mj6zd-elasticsearch-analysis-lemmagen-6.3.2
```
