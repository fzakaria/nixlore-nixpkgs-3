From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sat, 06 Apr 2019 01:57:06 +0000
Message-ID: <56719.c480464945@nixpkgs.nixlore.dev>
In-Reply-To: <56719@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#issuecomment-480464945
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the PR to stay more in line with https://github.com/NixOS/rfcs/pull/42, options have been removed and you can now fully configure `miniflux`.

Note that the default credentials will be in the store, it doesn't looks like a great deal since it is public knowledge.
