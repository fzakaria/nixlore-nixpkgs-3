From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: change default keyType to ec256
Date: Tue, 24 Mar 2020 00:26:07 +0000
Message-ID: <83121.c602931631@nixpkgs.nixlore.dev>
In-Reply-To: <83121@nixpkgs.nixlore.dev>
References: <83121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83121#issuecomment-602931631
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, at least one non-Let's Encrypt ACME provider, [Buypass Go SSL](https://www.buypass.com/ssl/products/go-ssl-campaign), supports P-256 but not P-384 (at least according to that page and their [Certification Practice Statement](https://www.buypass.com/security/ca-documentation-legal/_/attachment/download/f83a9c79-865e-4664-be37-2be08d27e5a7:2665ecb15d0970bcd6a66cc2027ba2bd451f3bb6/cpsSSL_ACME-2019-10-18.pdf)).
