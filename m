From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicity: enable tests
Date: Sun, 19 May 2019 09:03:33 +0000
Message-ID: <60956.r239227718@nixpkgs.nixlore.dev>
In-Reply-To: <60956@nixpkgs.nixlore.dev>
References: <60956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60956#pullrequestreview-239227718
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If you disable the test suite on Darwin only, i.e. by adding `doCheck = !stdenv.isDarwin`, then we can merge IMHO!
