From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.8 retains runtime reference on the python that built it
Date: Tue, 21 Aug 2018 18:56:09 +0000
Message-ID: <17789.c414784257@nixpkgs.nixlore.dev>
In-Reply-To: <17789@nixpkgs.nixlore.dev>
References: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789#issuecomment-414784257
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else is looking for the python tools: They're under "share/clang" in the `clang.cc.python` package
