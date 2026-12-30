From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: remove nettle propagation
Date: Wed, 30 Dec 2026 12:49:55 +0000
Message-ID: <609016.c8221399499@nixpkgs.nixlore.dev>
In-Reply-To: <609016@nixpkgs.nixlore.dev>
References: <609016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609016#issuecomment-8221399499
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fine for static, I'm a bit worried how many consumers this will break.
`curlWithGnuTls` is one I found so far.
