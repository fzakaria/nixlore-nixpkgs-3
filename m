From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Sun, 17 Dec 2017 05:27:50 +0000
Message-ID: <30332.c352233446@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-352233446
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't have plans for any updates, but I remember seeing issues created about that. Even with yearly bumps, a contributor will need to publish the updated tarballs, so they would have to either negotiate with the existing mirror or set up their own mirror. With IPFS, any nixpkgs contributor can prepare a bump entirely on their own without making a commitment to hosting it.

I also got a response from guys at Eternum, they say that the file didn't get pinned on their end. From what I understood, the issue is with IPFS API that doesn't allow to get the status of the pin. If there is any flaky IPFS interaction (original node inaccessible), the pinning will fail and there will be no automatic retry. I guess, their service is not perfect because of that.
