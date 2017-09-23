From: "cocreature" <cocreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ghcjsHEAD: possibly fix template-haskell issue
Date: Sat, 23 Sep 2017 04:52:15 +0000
Message-ID: <29564.c331610676@nixpkgs.nixlore.dev>
In-Reply-To: <29564@nixpkgs.nixlore.dev>
References: <29564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29564#issuecomment-331610676
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk That error is probably fixed by https://github.com/ghcjs/shims/commit/85395dce971e23a39e5f93af4ed139ca36d4e448. I already made a PR to bump the shims in #29586. BTW your PRs to `ghcjs` and `ghcjs-boot` have finally been merged so we should be able to move back to tracking the official repos but I had some trouble when I tried that and didn’t get around to investigating further so far.
