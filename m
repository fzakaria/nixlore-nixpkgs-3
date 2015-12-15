From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq error: cannot open or create lease file
Date: Tue, 15 Dec 2015 13:27:26 +0000
Message-ID: <11718.c164764497@nixpkgs.nixlore.dev>
In-Reply-To: <11718@nixpkgs.nixlore.dev>
References: <11718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11718#issuecomment-164764497
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, does it work if you add the interfaces to `networking.firewall.trustedInterfaces`?
