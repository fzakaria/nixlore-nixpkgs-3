From: "craigem" <craigem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iputils: Completed missing meta.longDescription
Date: Tue, 16 Jul 2019 01:30:08 +0000
Message-ID: <64772.c511628773@nixpkgs.nixlore.dev>
In-Reply-To: <64772@nixpkgs.nixlore.dev>
References: <64772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64772#issuecomment-511628773
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great questions @Yarny0 and @teto. Thanks for taking the time to review this PR.

To answer the "why" succinctly, I am preparing to build a NixOS image for the Librem5 phone (current efforts based on replicating the PureOS qemu-x86_64 image) and as part of my QA process, I'm comparing the packages they've used versus what is/isn't available in nixpkgs, what needs packaging, patching and what needs upgrading.

As a result, I'm hitting packages with missing meta data (not always just longDescription, see [PR #64725](https://github.com/NixOS/nixpkgs/pull/64725)), data I already have to hand as a result of my QA process and I just need to take a minute to do a PR to fill it out.

So this PR is really just an out spring of other work, that seemed both a trivial and useful side effect.

In my 12 months of using NixOS, missing meta data has been a frequent niggle, so now, armed with all the information already, when the missing meta data seems useful to myself, it's probably useful to others so I've been adding it.

So in the case of IP utils, I already had the more complete information and felt it would have been useful so I've created this PR.

Hope that helps :-)
