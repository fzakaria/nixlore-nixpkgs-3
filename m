From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Thu, 23 Aug 2018 22:05:15 +0000
Message-ID: <44389.c415586135@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-415586135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44389&attempt_id=14de0884-862c-4284-9f19-b94d8aa38c11)

Attempted: elasticsearchPlugins.discovery-ec2, elasticsearchPlugins.elasticsearch_analysis_lemmagen

The following builds were skipped because they don't evaluate on x86_64-linux: elasticsearch, elasticsearch6, kibana, logstash

Partial log (click to expand)
```
 * Classname: org.elasticsearch.plugin.analysis.lemmagen.AnalysisLemmagenPlugin
plugin has a policy file with no additional permissions
-> Installed elasticsearch-analysis-lemmagen
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7ll1sznzpz1m9wdd5s2dg5j9z9d3gmnp-elasticsearch-analysis-lemmagen-6.3.2
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7ll1sznzpz1m9wdd5s2dg5j9z9d3gmnp-elasticsearch-analysis-lemmagen-6.3.2
checking for references to /build in /nix/store/7ll1sznzpz1m9wdd5s2dg5j9z9d3gmnp-elasticsearch-analysis-lemmagen-6.3.2...
/nix/store/9f6f1kcdbnbjxsxm9afqxnaa302dilgw-elasticsearch-discovery-ec2-18.09pre-git
/nix/store/7ll1sznzpz1m9wdd5s2dg5j9z9d3gmnp-elasticsearch-analysis-lemmagen-6.3.2
```
