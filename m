From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Tue, 29 Oct 2019 21:29:32 +0000
Message-ID: <72199.c547637851@nixpkgs.nixlore.dev>
In-Reply-To: <72199@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#issuecomment-547637851
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated closure size informations above, because static lib sneaked in before.
Now that we install only shared lib + headers and no static lib and no test program/datas the closure size is actually lower than v5.6.5
