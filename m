From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cmakeBuildType and dontAddCmakeBuildType variables to be able to make Debug builds.
Date: Sun, 21 Aug 2016 22:39:28 +0000
Message-ID: <17828.c241286880@nixpkgs.nixlore.dev>
In-Reply-To: <17828@nixpkgs.nixlore.dev>
References: <17828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17828#issuecomment-241286880
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rasendubi Thanks for linking me in! I've added [a commit](https://github.com/NixOS/nixpkgs/pull/17886/commits/4e5570719fbd79fd0fa30db0d1ba6e836f164054) to address this in my PR #17886 - I think this is a prime example of why sets are a more ergonomic approach to `cmakeFlags`.
