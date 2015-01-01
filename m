From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added openarena 0.8.8
Date: Thu, 01 Jan 2015 16:40:43 +0000
Message-ID: <5461.c68491097@nixpkgs.nixlore.dev>
In-Reply-To: <5461@nixpkgs.nixlore.dev>
References: <5461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5461#issuecomment-68491097
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wyvie @jagajaga This broke master because stdenv.glibc doesn't exist (?!). See e.g. https://travis-ci.org/NixOS/nixpkgs/builds/45582143 (at the bottom)
