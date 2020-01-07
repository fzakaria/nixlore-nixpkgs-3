From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: 2.62.2 -> 2.62.3
Date: Tue, 07 Jan 2020 11:17:25 +0000
Message-ID: <77063.c571545223@nixpkgs.nixlore.dev>
In-Reply-To: <77063@nixpkgs.nixlore.dev>
References: <77063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77063#issuecomment-571545223
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

News looks okay: 
- Fix leak of base iostream (or base datagram socket), 2.62 regression
- Fix duplicate notifies of peer-certificate and peer-certificate-errors
- Fix obscure corner case where SNI might not work
