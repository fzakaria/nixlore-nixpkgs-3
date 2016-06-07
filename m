From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improvements for FHS user chrootenv
Date: Tue, 07 Jun 2016 01:09:05 +0000
Message-ID: <16030.c224134361@nixpkgs.nixlore.dev>
In-Reply-To: <16030@nixpkgs.nixlore.dev>
References: <16030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16030#issuecomment-224134361
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW I have an experimental branch which uses `/etc/ld-nix.so.cache` instead of `LD_LIBRARY_PATH` to find libraries. It is more close to what happens on actual FHS systems and survives environment cleanups, but I haven't yet found a use case when it's needed (I thought I did but it turned out the problem was somewhere else) so I left this as is for now. If someone wants it, ping me!
