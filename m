From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crda, once again, does not build with libressl
Date: Thu, 07 Mar 2019 08:36:59 +0000
Message-ID: <56993.c470434823@nixpkgs.nixlore.dev>
In-Reply-To: <56993@nixpkgs.nixlore.dev>
References: <56993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56993#issuecomment-470434823
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qolii - fc4a8f63c4e46652d484b127162641be36481363 was merged about a week ago; I'm not near a NixOS machine right now, but maybe try reverting that on a fork and see if `crda` builds once again?
