From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flent: 1.2.2 -> 1.3.0
Date: Fri, 09 Aug 2019 07:06:26 +0000
Message-ID: <66323.c519805938@nixpkgs.nixlore.dev>
In-Reply-To: <66323@nixpkgs.nixlore.dev>
References: <66323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66323#issuecomment-519805938
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's provide a full version by default then. Pass an `extraPrograms ? [ ]` parameter and from all-packages.nix pass the required 3rd party programs: iperf/netperf etc. 
It's not like these are huge programs anyway. Would be good to see the change in closure size though.
