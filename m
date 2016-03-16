From: "lally" <lally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide more assistance for users to find SSL certificates (the "unable to get local issuer certificate" problem)
Date: Wed, 16 Mar 2016 13:04:24 +0000
Message-ID: <3382.c197314856@nixpkgs.nixlore.dev>
In-Reply-To: <3382@nixpkgs.nixlore.dev>
References: <3382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-197314856
X-GitHub-Login: lally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hacky fix was to put `export GIT_SSL_CAINFO=/etc/ssl/certs/ca-certificates.crt` in my .bashrc.
