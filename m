From: "vizanto" <vizanto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] SmartOS fixes, and some new packages.
Date: Thu, 03 Apr 2014 18:28:22 +0000
Message-ID: <2117.c39487207@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117#issuecomment-39487207
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, turns out the gawk package has another libtool script in a nested folder... So this simple sed is not enough.
