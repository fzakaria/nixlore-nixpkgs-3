From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Mon, 18 May 2020 11:51:24 +0000
Message-ID: <87853.c630129957@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-630129957
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `.editorconfig` and its linters doesn't seem to offer that much control over how it's enforced or have the concept of existing/new errors.

A couple of linters do have some options e.g. exclude some files or disable a type of check but that's about it.
