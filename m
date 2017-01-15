From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kubernetes: 1.4.6 -> 1.5.1
Date: Sun, 15 Jan 2017 12:32:10 +0000
Message-ID: <21125.c272692299@nixpkgs.nixlore.dev>
In-Reply-To: <21125@nixpkgs.nixlore.dev>
References: <21125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21125#issuecomment-272692299
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @moretea thanks! this looks good, squash into one commit and i can merge this. @matejc is working on multy-node cluster using flannel, and this update might also help him with some bugs he has.

Is there a PR for this? I could not find it. I guess that a general mechanism for [CNI](https://github.com/containernetworking/cni) should be the solution there. I'm willing to contribute to that.
