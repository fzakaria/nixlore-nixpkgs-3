From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ELK 5.6.9 & 6.2.4 & fixes for elasticsearch6 and logstash6 not starting up
Date: Sat, 07 Apr 2018 23:48:13 +0000
Message-ID: <36456.c379507293@nixpkgs.nixlore.dev>
In-Reply-To: <36456@nixpkgs.nixlore.dev>
References: <36456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36456#issuecomment-379507293
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I pushed a fix for #37102 and also a fix for `logstash6` not starting up due to unpatched shebangs. The `nixos/tests/elk.nix` now succeeds.

@globin care to review?
