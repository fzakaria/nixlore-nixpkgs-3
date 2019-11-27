From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdk: broken link update
Date: Wed, 27 Nov 2019 14:41:31 +0000
Message-ID: <73984.c559115159@nixpkgs.nixlore.dev>
In-Reply-To: <73984@nixpkgs.nixlore.dev>
References: <73984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73984#issuecomment-559115159
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg eval

@dredozubov You did exactly what we asked, thank you. The issue with reviewers is a known one. One possible workaround is to first force push a common commit of both master and staging into your PR branch, then change the target branch of your PR on github (at this time your PR will have no changes), then you push current staging + your changes back to your PR branch. This time made me realise that we should really document this procedure.
