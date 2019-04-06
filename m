From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 3.4.9 -> 3.4.10, redmine_4: 4.0.2 -> 4.0.3
Date: Sat, 06 Apr 2019 14:34:21 +0000
Message-ID: <59059.c480508961@nixpkgs.nixlore.dev>
In-Reply-To: <59059@nixpkgs.nixlore.dev>
References: <59059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59059#issuecomment-480508961
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux test fails with `machine# [ 469.570712] systemd[1]: redmine.service: Start-pre operation timed out. Terminating.` on the bot but runs successfully on my local machine.
