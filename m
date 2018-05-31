From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow is broken.
Date: Thu, 31 May 2018 04:30:59 +0000
Message-ID: <41163.c393398885@nixpkgs.nixlore.dev>
In-Reply-To: <41163@nixpkgs.nixlore.dev>
References: <41163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41163#issuecomment-393398885
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp #41259 build without any error.

~~~~
$ nix-shell -I nixpkgs="https://github.com/NixOS/nixpkgs/archive/0704c7e17b904aceefec80e26f58e0da10a951ae.tar.gz" -p python3Packages.tensorflow
~~~~
