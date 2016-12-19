From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 20161209 -> 20161218
Date: Mon, 19 Dec 2016 15:55:49 +0000
Message-ID: <21282.c268000265@nixpkgs.nixlore.dev>
In-Reply-To: <21282@nixpkgs.nixlore.dev>
References: <21282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21282#issuecomment-268000265
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm it breaks the protocol (header +3 bytes) for 4-byte aligning.
