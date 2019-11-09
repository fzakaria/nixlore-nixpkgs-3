From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 12.4.1 -> 12.4.2
Date: Sat, 09 Nov 2019 07:23:11 +0000
Message-ID: <72894.c552074509@nixpkgs.nixlore.dev>
In-Reply-To: <72894@nixpkgs.nixlore.dev>
References: <72894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72894#issuecomment-552074509
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Ah, yeah, that seems to be due to [this issue](https://github.com/libgit2/git2go/issues/487) in git2go. Thanks for backporting!
