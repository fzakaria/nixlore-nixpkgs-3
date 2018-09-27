From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: Clean up Gemfile
Date: Thu, 27 Sep 2018 06:31:36 +0000
Message-ID: <47310.c424974350@nixpkgs.nixlore.dev>
In-Reply-To: <47310@nixpkgs.nixlore.dev>
References: <47310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47310#issuecomment-424974350
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks for the review.
AFAIK they stopped publishing vagrant updates to rubygems a while ago, and if you try to install it from there it just prints out an error message about that not being supported.
We shouldn't be trying to get vagrant from rubygems at all, I believe.
