From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sat, 29 Oct 2016 22:24:05 +0000
Message-ID: <19973.c257119575@nixpkgs.nixlore.dev>
In-Reply-To: <19973@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#issuecomment-257119575
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus @vcunat alright - refactoring done. Please have a look. Maybe I should create a new PR for this?

@NeQuissimus I am now only adding python as build input if npm is not disabled.
