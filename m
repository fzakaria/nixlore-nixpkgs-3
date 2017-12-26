From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/doc/manual: incompatibilities are not reflected
Date: Tue, 26 Dec 2017 09:49:25 +0000
Message-ID: <32156.c353947655@nixpkgs.nixlore.dev>
In-Reply-To: <32156@nixpkgs.nixlore.dev>
References: <32156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32156#issuecomment-353947655
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late answer, I think creating one per issue is the best way to keep it updated, as these are likely contributed by different persons with different reviewers.

Feel free to do as you prefer, one per PR should be the best for reviewers. One big PR should imply that you will need multiple reviewers to double check all your commits, and might take more time to get everything merged without additional round-trips.

@globin Maybe this could be added to the release management check-list? i.e. to ping each person who added such backward incompatibility notice to double check examples in the documentation to ensure that all examples are still working as expected.
