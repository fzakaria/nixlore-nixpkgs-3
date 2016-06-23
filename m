From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn service waits a long time and fails
Date: Thu, 23 Jun 2016 00:47:39 +0000
Message-ID: <7703.c227919600@nixpkgs.nixlore.dev>
In-Reply-To: <7703@nixpkgs.nixlore.dev>
References: <7703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7703#issuecomment-227919600
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you all specify if you're using the more robust PKI methods, or the static key configuration method? With the more robust PKI method, this is a non-issue. When using static key, the server appears to expect a client to connect before indicating it is healthy.
