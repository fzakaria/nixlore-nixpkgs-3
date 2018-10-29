From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea can't intialize repositories during creation
Date: Mon, 29 Oct 2018 15:55:24 +0000
Message-ID: <49404.c433965822@nixpkgs.nixlore.dev>
In-Reply-To: <49404@nixpkgs.nixlore.dev>
References: <49404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49404#issuecomment-433965822
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this is that the `gitea` package doesn't include templates for README and other initial repository contents. It's easy to fix, I'll submit a PR.
