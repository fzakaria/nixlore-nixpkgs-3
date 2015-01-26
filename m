From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fix for cross-compiling
Date: Mon, 26 Jan 2015 06:58:58 +0000
Message-ID: <5977.c71420821@nixpkgs.nixlore.dev>
In-Reply-To: <5977@nixpkgs.nixlore.dev>
References: <5977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5977#issuecomment-71420821
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it weird to have these two scripts depend on each other? Wouldn't it be better to make sure the cross script runs later and moves CC to BUILD_CC etc? Or would that be more error people?
