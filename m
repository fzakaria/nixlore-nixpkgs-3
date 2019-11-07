From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.24.3 -> 1.25.0
Date: Thu, 07 Nov 2019 23:41:14 +0000
Message-ID: <72892.c551317023@nixpkgs.nixlore.dev>
In-Reply-To: <72892@nixpkgs.nixlore.dev>
References: <72892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72892#issuecomment-551317023
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it fixes `pythonPackages.grpcio-tools` on armv6l, but `grpc` fails due to the same issue, but that started happening with the update to 1.24.3, so that shouldn't block this PR. I will try to fix it upstream when I get a chance.
