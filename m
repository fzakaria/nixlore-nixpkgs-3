From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Wed, 26 Nov 2014 10:24:42 +0000
Message-ID: <4997.c64543042@nixpkgs.nixlore.dev>
In-Reply-To: <4997@nixpkgs.nixlore.dev>
References: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-64543042
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think so, they probably only worked on Darwin due to the clang-wrapper setting `$CC`.
