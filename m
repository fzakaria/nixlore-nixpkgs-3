From: "gianlucarenzi" <gianlucarenzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: removing linux kernel config option gives error: option not set correctly: CGROUP_WRITEBACK (wanted 'n', got 'y')
Date: Tue, 09 Jun 2020 06:57:17 +0000
Message-ID: <83480.c641074283@nixpkgs.nixlore.dev>
In-Reply-To: <83480@nixpkgs.nixlore.dev>
References: <83480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83480#issuecomment-641074283
X-GitHub-Login: gianlucarenzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, no other way to disable **ONLY** than recompiling a new kernel for that? No cmdline parameter like "cgroup.writeback=0" or similar??? It's a real pity I cannot use stock Debian Buster linux kernel as it is... Modifiying kernel is too invasive to me...
