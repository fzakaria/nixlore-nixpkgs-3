From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Tue, 22 May 2018 21:39:24 +0000
Message-ID: <40932.c391149549@nixpkgs.nixlore.dev>
In-Reply-To: <40932@nixpkgs.nixlore.dev>
References: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932#issuecomment-391149549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't you use `!(vhost ? sslCertificate)` instead of `vhost.sslCertificate == null`?
