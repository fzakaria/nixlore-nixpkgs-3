From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go 1.6 on Darwin doesn't build
Date: Fri, 10 Mar 2017 16:53:44 +0000
Message-ID: <18223.c285722307@nixpkgs.nixlore.dev>
In-Reply-To: <18223@nixpkgs.nixlore.dev>
References: <18223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18223#issuecomment-285722307
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SSL_CERT_FILE has been renamed to NIX_SSL_CERT_FILE recently. If I set `export SSL_CERT_FILE=$NIX_SSL_CERT_FILE` then it's fine
