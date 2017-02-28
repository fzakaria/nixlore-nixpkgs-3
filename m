From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Tue, 28 Feb 2017 21:22:27 +0000
Message-ID: <20726.c283164173@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-283164173
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood after using the PR for the past 6 days, I didn't experienced any farther crashes after the initial problem which was solved by rolling back, starting stream, closing steam, and then going to the version with the PR again.

I failed to reproduce the bug, so I think it might be some internal bug in steam, exposed by the change.
I'm using Nvidia's driver.
