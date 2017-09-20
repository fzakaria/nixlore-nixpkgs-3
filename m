From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 20 Sep 2017 16:58:01 +0000
Message-ID: <29295.c330915123@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-330915123
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer to just make a minimum implementation now for NixOS 17.09.

This makes sense. So, if you don't think that the currently implemented approach (`manageGitoliteRc` enabled by default, with a warning in case of conflict) is appropriate, I'll remove this option as per my previous comment.
