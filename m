From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More purity in native stdenvs?
Date: Wed, 28 Aug 2013 10:10:28 +0000
Message-ID: <874.c23403758@nixpkgs.nixlore.dev>
In-Reply-To: <874@nixpkgs.nixlore.dev>
References: <874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/874#issuecomment-23403758
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, native stdenv tends to have `/usr/local/bin` in $PATH, which causes a lot of trouble. It would be great to clean that up. Alas, it's a lot of effort ...
