From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Sat, 20 Apr 2019 12:51:38 +0000
Message-ID: <59364.c485113001@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-485113001
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot Even when I turn on easyCerts though sadly it still fails. The main problem seems to be the following error:

`x509: certificate is valid for 127.0.0.1, not localhost`

Sounds like the cert is being generated for an IP and not a "domain" (kind of.)
