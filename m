From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix: fix default postfix config
Date: Fri, 26 Jan 2018 13:28:58 +0000
Message-ID: <34060.c360784510@nixpkgs.nixlore.dev>
In-Reply-To: <34060@nixpkgs.nixlore.dev>
References: <34060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34060#issuecomment-360784510
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a mention in the release notes and a commit to add commas between list option elements. This makes the output of `postconf` nicer even though they are technically not needed.
