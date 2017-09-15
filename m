From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Fri, 15 Sep 2017 13:15:50 +0000
Message-ID: <29254.c329779455@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-329779455
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7: Since I've learned that upgrading the `xnu` kernel might break support for macOS < 10.12, I've instead opted for teaching the valgrind build how to figure out which version of `xnu` we use in nixpkgs. Build seems to work fine on 10.11.6 at least.
