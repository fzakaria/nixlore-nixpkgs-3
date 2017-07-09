From: "hectorj" <hectorj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sun, 09 Jul 2017 13:48:42 +0000
Message-ID: <27257.c313920979@nixpkgs.nixlore.dev>
In-Reply-To: <27257@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#issuecomment-313920979
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to understand why the Travis build failed, but the logs are huge and don't seem to mention `zipkin`

(but they end with `The log length has exceeded the limit of 4 MB (this usually means that the test suite is raising the same exception over and over).` so I am guessing the base build is just too verbose for Travis)
