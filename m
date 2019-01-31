From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `gcc` from `gcc-wrapper-7.4.0` not accept `-no-pie`? (darwin)
Date: Thu, 31 Jan 2019 18:17:31 +0000
Message-ID: <55006.c459449273@nixpkgs.nixlore.dev>
In-Reply-To: <55006@nixpkgs.nixlore.dev>
References: <55006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55006#issuecomment-459449273
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdlib is clang only. I'm not sure about -no-pie though. Here's a thread on why that's the case:

https://stackoverflow.com/questions/19774778/when-is-it-necessary-to-use-use-the-flag-stdlib-libstdc
