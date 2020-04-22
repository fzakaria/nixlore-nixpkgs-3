From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 04:06:13 +0000
Message-ID: <85640.c617536599@nixpkgs.nixlore.dev>
In-Reply-To: <85640@nixpkgs.nixlore.dev>
References: <85640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85640#issuecomment-617536599
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark You say "purity", but what you describe is actually "isolation". Latter, to some degree, can be achieved in different many ways depending on what task you have. It's really up to user to decide what kind of isolation they want to have. The problem is, I think, that putting `texlive.combined.scheme-small` for default setting would not satisfy any of the users, and may lead to some surprises for those who are not expecting this wrapper.
