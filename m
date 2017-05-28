From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add composeExtensions for composing extension functions
Date: Sun, 28 May 2017 08:32:47 +0000
Message-ID: <24716.c304500538@nixpkgs.nixlore.dev>
In-Reply-To: <24716@nixpkgs.nixlore.dev>
References: <24716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24716#issuecomment-304500538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, using folds explicitly would be a more idiomatic way, at least if we had a `forldr1` or `foldl1`, but it's easy enough to write those.
