From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plan9port: 2019-02-25 -> 2020-01-08
Date: Fri, 10 Apr 2020 18:03:32 +0000
Message-ID: <84920.c612148343@nixpkgs.nixlore.dev>
In-Reply-To: <84920@nixpkgs.nixlore.dev>
References: <84920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84920#issuecomment-612148343
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it doesn't support aarch64 either; let's mark `meta.platforms` with linux and darwin only?
