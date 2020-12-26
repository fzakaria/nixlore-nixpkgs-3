From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Sat, 26 Dec 2020 21:06:32 +0000
Message-ID: <84158.c751396188@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#issuecomment-751396188
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a quick glance at the related PRs and still doesn't look like it's possible. The earliest I went was stage-2 I believe (I don't remember)?

I think I broke initrd without plymouth (or at least if there are any secrets needed to be inputted) with the latest commit but I'll just keep it there since I usually just had it as a stash locally.
