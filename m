From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot: don't use makeWrapper
Date: Mon, 04 Jan 2016 16:55:11 +0000
Message-ID: <12136.c168732830@nixpkgs.nixlore.dev>
In-Reply-To: <12136@nixpkgs.nixlore.dev>
References: <12136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12136#issuecomment-168732830
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nathan7 I agree that makeWrapper is a bit unnecessary. I've got a local patch for this that takes a similar approach but in a slightly less hacky way that is also more up to date with the latest version of the boot shell script. I'll submit a PR shortly for comparison.
