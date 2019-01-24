From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: link with libgcc_s
Date: Thu, 24 Jan 2019 03:05:24 +0000
Message-ID: <54526.c457049692@nixpkgs.nixlore.dev>
In-Reply-To: <54526@nixpkgs.nixlore.dev>
References: <54526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54526#issuecomment-457049692
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it depends on how many of these kind of fixes are needed. If there are lots of libgcc_s that now need to be added, we probably need to figure out how to get things to pick up the "default" one.
