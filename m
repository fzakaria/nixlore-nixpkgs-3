From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Tue, 14 Nov 2017 19:59:06 +0000
Message-ID: <30552.c344379499@nixpkgs.nixlore.dev>
In-Reply-To: <30552@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#issuecomment-344379499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @FRidh for taking a close look at this PR. I've clearly bitten off more than I can chew but I'm glad to put in the work to get this ready to merge. I've implemented all of the changes you've requested except for the one involving mock. I've confirmed that the module that uses mock is available to the user at runtime and so it has to be included as an install dependency.
