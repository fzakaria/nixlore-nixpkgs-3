From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] xandikos: init at 0.0.6
Date: Wed, 01 Nov 2017 16:35:47 +0000
Message-ID: <31096.c341161737@nixpkgs.nixlore.dev>
In-Reply-To: <31096@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096#issuecomment-341161737
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like `dulwich` gets build with `fastimport`, which is _not_ python3 in nixpkgs, but `xandikos` needs/is python3.

Can someone tell me what to do?
