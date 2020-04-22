From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Improve backport instructions
Date: Wed, 22 Apr 2020 05:56:23 +0000
Message-ID: <85727.c617567461@nixpkgs.nixlore.dev>
In-Reply-To: <85727@nixpkgs.nixlore.dev>
References: <85727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85727#issuecomment-617567461
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure whether we should describe how to use `git`. While I can understand having a full set of instructions can be helpful to newcomers that are also somewhat unfamiliar with `git`, people use `git` differently. For example, I typically work with a detached HEAD, and push to `refs/heads/<somebranch>` without creating a local branch first.

Not saying it's not correct, but keep it in mind when writing instructions.
