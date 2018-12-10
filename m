From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver version incompatible to Firefox version
Date: Mon, 10 Dec 2018 09:56:21 +0000
Message-ID: <50380.c445756398@nixpkgs.nixlore.dev>
In-Reply-To: <50380@nixpkgs.nixlore.dev>
References: <50380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50380#issuecomment-445756398
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce that, @erikarvstedt. For me your series of commands "works"
- it opens an empty Firefox window
- it runs with exit code `0` and without any output except that caused by nix building/fetching
