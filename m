From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Sat, 01 Jun 2019 08:53:06 +0000
Message-ID: <62325.c497926796@nixpkgs.nixlore.dev>
In-Reply-To: <62325@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#issuecomment-497926796
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think backporting all wireguard snapshots makes more sense. This is what I used to do in the past.
