From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 18.3 -> 18.3.4
Date: Thu, 23 Jun 2016 02:19:22 +0000
Message-ID: <16244.c227932219@nixpkgs.nixlore.dev>
In-Reply-To: <16244@nixpkgs.nixlore.dev>
References: <16244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16244#issuecomment-227932219
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't bother updating `ejabberd` hash, it's unfortunately nondeterministic now (working on fixing that). LGTM, I'll try building `ejabberd` and merge if it's OK.
