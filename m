From: "nzhang-zh" <nzhang-zh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Sun, 20 Jan 2019 21:01:53 +0000
Message-ID: <51258.c455902063@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-455902063
X-GitHub-Login: nzhang-zh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tmplt 
I was a bit lazy and did not specify all public ip ranges when excluding server endpoint from allowedIPs.   
Should be routing all traffic if you do though.   
Option 2 should cover anything other than the server endpoint itself, but I would have to add more rules to exclude private ip ranges.
