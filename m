From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sslh: make it possible (and the default) to listen on ipv6, plus regression test
Date: Thu, 13 Feb 2020 21:28:56 +0000
Message-ID: <77982.c585980448@nixpkgs.nixlore.dev>
In-Reply-To: <77982@nixpkgs.nixlore.dev>
References: <77982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77982#issuecomment-585980448
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the implementation of the test to use `$SSH_CONNECTION` to find the apparent remote ip instead of journalctl. I expect this will solve the issues you experienced, @fpletz .
