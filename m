From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow untrusted certs for fixed-output derivations
Date: Mon, 20 May 2013 17:21:18 +0000
Message-ID: <540.c18159953@nixpkgs.nixlore.dev>
In-Reply-To: <540@nixpkgs.nixlore.dev>
References: <540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540#issuecomment-18159953
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1. fetchurl is already using curl --insecure, and I trust sha256 sums.
