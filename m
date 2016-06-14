From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-manager: git-2016-03-02 -> 2016-06-04
Date: Tue, 14 Jun 2016 09:34:50 +0000
Message-ID: <16165.c225829471@nixpkgs.nixlore.dev>
In-Reply-To: <16165@nixpkgs.nixlore.dev>
References: <16165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16165#issuecomment-225829471
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although the Travis build fails, it seems to be because of Travis itself, as it has been reporting that it cannot run `configure` or `autogen.sh` in other PRs too, although the scripts are there and have execution permissions.

It works locally for me.
