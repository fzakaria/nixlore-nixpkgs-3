From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Port to stable
Date: Wed, 19 Oct 2016 16:57:42 +0000
Message-ID: <19694.c254874672@nixpkgs.nixlore.dev>
In-Reply-To: <19694@nixpkgs.nixlore.dev>
References: <19694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19694#issuecomment-254874672
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From command line: checkout the release branch, then `git cherry-pick -x <commit-hash-of-master-commit>`.

Would be nice to have some web service / GUI to help with cherry-pick management.
