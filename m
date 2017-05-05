From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: python: pandas 0.19.2 failing tests
Date: Fri, 05 May 2017 18:06:50 +0000
Message-ID: <25417.c299535448@nixpkgs.nixlore.dev>
In-Reply-To: <25417@nixpkgs.nixlore.dev>
References: <25417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25417#issuecomment-299535448
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be related to a bug in numpy (numpy/numpy#8487) that was fixed in numpy 1.12.1. I'm trying to build again against that version and I'll see if that fixes it.
