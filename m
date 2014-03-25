From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Tue, 25 Mar 2014 19:44:30 +0000
Message-ID: <2020.c38611290@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38611290
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 That's probably safe. It's basically equivalent to what Gentoo does.

@vcunat I could adapt this patch very simply to do that. I don't think it would cause a rebuild for anyone who already has Freetype, and it would stop redistribution immediately. Should I amend the pull request?
