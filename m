From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 3.4.9 -> 3.4.10 (18.09 backport)
Date: Sat, 06 Apr 2019 13:47:37 +0000
Message-ID: <59062.c480505504@nixpkgs.nixlore.dev>
In-Reply-To: <59062@nixpkgs.nixlore.dev>
References: <59062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59062#issuecomment-480505504
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux test fails with `machine# [ 462.884785] systemd[1]: redmine.service: Failed with result 'timeout'.` on the bot but runs successfully on my local machine.
