From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update ffmpeg dependency to 0.10 in oraclejdk7
Date: Wed, 04 Jun 2014 08:21:01 +0000
Message-ID: <2101.c45063409@nixpkgs.nixlore.dev>
In-Reply-To: <2101@nixpkgs.nixlore.dev>
References: <2101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2101#issuecomment-45063409
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone understand why the expression is using **both** libav and ffmpeg? That looks very bogus. (Not introduced by this PR, but this was the last time either was touched.)
