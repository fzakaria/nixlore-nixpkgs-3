From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumeric: fix wrapping
Date: Sun, 27 Jan 2019 11:17:32 +0000
Message-ID: <54638.r196822730@nixpkgs.nixlore.dev>
In-Reply-To: <54638@nixpkgs.nixlore.dev>
References: <54638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54638#pullrequestreview-196822730
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems good, thanks!

Darwin: the hook has a conditional code for dconf that looks "equivalent", and in the past month the build of gnumeric [has been blocked](https://hydra.nixos.org/job/nixpkgs/trunk/gnumeric.x86_64-darwin/all) by a failing dependency anyway.

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
