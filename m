From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.jinja2: disable tests on 32bit systems
Date: Mon, 24 Feb 2020 00:53:20 +0000
Message-ID: <80888.c590137978@nixpkgs.nixlore.dev>
In-Reply-To: <80888@nixpkgs.nixlore.dev>
References: <80888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80888#issuecomment-590137978
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are passing in 19.09. I bisected and 183c6b91dbe3d0a565d2107f8da6e126a35ff00f came up.
I still have no idea how a test could crash python.
