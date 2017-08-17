From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] efl: add version 1.20.2
Date: Thu, 17 Aug 2017 17:02:20 +0000
Message-ID: <27941.c323133798@nixpkgs.nixlore.dev>
In-Reply-To: <27941@nixpkgs.nixlore.dev>
References: <27941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27941#issuecomment-323133798
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the PR is ready for committing.

I am keeping two versions of `efl`: the current one (1.19.1) for `ephoto`, and the new one (1.20.2). When a new release of `ephoto` which works with 1.20.x is available, we can drop version 1.19.1.
