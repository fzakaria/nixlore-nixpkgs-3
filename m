From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Sat, 08 Jul 2017 18:18:35 +0000
Message-ID: <27105.c313872720@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-313872720
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed `networking.extraLocalHosts`
Added `networking.hosts` as described in [comment](https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-313791494) in this thread.
Also added option `networking.fqdn`, just to be able to pin FQDN in one place.
