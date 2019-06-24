From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: Elasticsearch command line utilities broken
Date: Mon, 24 Jun 2019 17:52:17 +0000
Message-ID: <56064.c505113095@nixpkgs.nixlore.dev>
In-Reply-To: <56064@nixpkgs.nixlore.dev>
References: <56064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56064#issuecomment-505113095
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@apeschar, no this does not seem to help:
```
# JAVA_HOME=$(nix eval --raw -f nixpkgs jre_headless) ES_HOME=/var/lib/elasticsearch elasticsearch-cli
Error: Could not find or load main class 
```

*edit* Fixed clipboard mishap.
