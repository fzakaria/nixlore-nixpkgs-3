From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libpcap: 1.8.1 -> 1.9.0
Date: Thu, 29 Nov 2018 09:26:21 +0000
Message-ID: <51216.c442764438@nixpkgs.nixlore.dev>
In-Reply-To: <51216@nixpkgs.nixlore.dev>
References: <51216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51216#issuecomment-442764438
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for the contribution.
Please take a peek at the [contributing](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) doc and the [manual](https://nixos.org/nixpkgs/manual/#chap-submitting-changes) for PR guidelines.
Check-boxes in the PR template are helpful for review, for example to indicate a local build has been tested on a given platform with/without sandboxing.

Your commit short message should be: `libpcap: 1.8.1 -> 1.9.0`
Also in this instance, this is going to rebuild a good number of packages (500+ on Linux) so the PR should be targeted at the `staging` branch.
One last nitpick while we're at it: `meta.homepage` could be updated to `https://www.tcpdump.org`
