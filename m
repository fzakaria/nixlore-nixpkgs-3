From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dde-api: init at 3.1.30 [WIP]
Date: Tue, 18 Sep 2018 13:34:31 +0000
Message-ID: <46833.c422395296@nixpkgs.nixlore.dev>
In-Reply-To: <46833@nixpkgs.nixlore.dev>
References: <46833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46833#issuecomment-422395296
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source distribution has makefiles to do the job. But I am not able to build the package as a go package. `go build` does not work directly.

I was not able to automatically generate `deps.nix`. I have handwritten it.
