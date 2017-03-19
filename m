From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have a ton of Erlang interpreters and even more top-level attributes for them
Date: Sun, 19 Mar 2017 16:35:29 +0000
Message-ID: <24047.c287628865@nixpkgs.nixlore.dev>
In-Reply-To: <24047@nixpkgs.nixlore.dev>
References: <24047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24047#issuecomment-287628865
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you say, the problem is a lack of a policy.

A policy which can be automated is to determine a set of different distributions to use as a baseline (for example CentOS <current version - 2 major versions>) in the case of a singleton set and then keep all the versions which are compatible with the operating systems in the earlier mentioned set.

Above is my proposal for a policy, but feel free to suggest others or to even open an issue specifically for this. I am in favor of a policy where a machine can decide the answer such that we eliminate discussion in the project regarding specific packages; if at some later point in time there might be a reason to discuss the policy, because of a changed environment, then that would be of later concern.
