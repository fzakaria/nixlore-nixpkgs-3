From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locatedb: fix startup fail due to systemd path capabilities
Date: Wed, 11 Oct 2017 13:04:56 +0000
Message-ID: <30312.c335802713@nixpkgs.nixlore.dev>
In-Reply-To: <30312@nixpkgs.nixlore.dev>
References: <30312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30312#issuecomment-335802713
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot about `systemd-tmpfiles`, turned out to be much simpler, I could remove the extra unit again and the first invocation problem vanished as well, of course.

@Mic92 thanks alot for the hint, just updated the PR.
