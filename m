From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cjdns: fix service for i686
Date: Fri, 18 May 2018 20:38:18 +0000
Message-ID: <40740.c390325610@nixpkgs.nixlore.dev>
In-Reply-To: <40740@nixpkgs.nixlore.dev>
References: <40740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40740#issuecomment-390325610
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test runs fine locally. Failure is an unrelated kernel panic during VM boot, probably an issue of the ofborg builder machine (seen these occasionally).
