From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: enable pkcs11Support
Date: Fri, 03 Aug 2018 07:57:43 +0000
Message-ID: <44382.c410176487@nixpkgs.nixlore.dev>
In-Reply-To: <44382@nixpkgs.nixlore.dev>
References: <44382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44382#issuecomment-410176487
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I made another modification to the Nix file containing the above code it suddenly did work. So, I expect this to be a nixops issue then, not a Nix issue. 

It certainly is a source of non-idempotency.
