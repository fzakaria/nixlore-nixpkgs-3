From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysnmp: add missing dep on pycryptodomex
Date: Mon, 31 Dec 2018 07:13:27 +0000
Message-ID: <53103.c450615071@nixpkgs.nixlore.dev>
In-Reply-To: <53103@nixpkgs.nixlore.dev>
References: <53103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53103#issuecomment-450615071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pycrypto` can be dropped: https://github.com/etingof/pysnmp/blob/v4.4.6/requirements.txt
