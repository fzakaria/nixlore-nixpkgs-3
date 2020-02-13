From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable most VM tests
Date: Thu, 13 Feb 2020 18:20:00 +0000
Message-ID: <80036.c585899555@nixpkgs.nixlore.dev>
In-Reply-To: <80036@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036#issuecomment-585899555
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps conditionally disable? For a "quick-tests" vs "release-test-all-the-things" jobset?

If resources are needed, perhaps a fundraising round would be a good idea? (or is the sort of agility lost w/these not easily addressed that way?)

Perhaps there are ways to slim the eval impact of our vm tests, with some re-use or something? (not sure how much that's been looked at...)

Disabled tests seem like they might as well be removed, which would be unfortunate indeed.
Since most contributors don't have the ability to run these tests regularly, would pushing to flakes be useful for evaluation costs or because .. these tests aren't run anymore by NixOS infra?
(not sure if the suggestion is to push into flakes for some eval-time improvements that don't require removing them...?)
