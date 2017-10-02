From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gogs: avoid creating symlinks each run
Date: Mon, 02 Oct 2017 20:55:47 +0000
Message-ID: <30030.c333662438@nixpkgs.nixlore.dev>
In-Reply-To: <30030@nixpkgs.nixlore.dev>
References: <30030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30030#issuecomment-333662438
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, patching it in the package itself. That's indeed a nicer way to go for people running the package by itself. I'll try to get that into the PR.
