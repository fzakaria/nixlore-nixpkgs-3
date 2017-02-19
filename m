From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 19 Feb 2017 18:36:06 +0000
Message-ID: <23000.c280938446@nixpkgs.nixlore.dev>
In-Reply-To: <23000@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#issuecomment-280938446
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maybe chose a difficult first PR - bundlerEnv is (mostly) an intermediate builder for lots of gems, so e.g. it doesn't have any ./result/bin of its own, but plenty of other outs rely on it working correctly. I can confirm it continues to work with `jekyll` and now works with `shex`, and I'm interested in sticking around to see this merged.
