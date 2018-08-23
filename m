From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Thu, 23 Aug 2018 23:26:28 +0000
Message-ID: <44389.c415604405@nixpkgs.nixlore.dev>
In-Reply-To: <44389@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#issuecomment-415604405
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I'm also working on the [ELK 6.3.2 -> 6.4.0 upgrade](https://github.com/Mic92/nixpkgs/compare/es6...LumiGuide:elk-6.4.0). The tests pass but the plugins: `elasticsearch_analysis_lemmagen` and `search_guard` haven't upgraded to 6.4 yet so they fail to install.
