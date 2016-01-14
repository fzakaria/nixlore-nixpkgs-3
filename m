From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsbeuter: patch memory leak
Date: Thu, 14 Jan 2016 07:51:40 +0000
Message-ID: <12374.c171565459@nixpkgs.nixlore.dev>
In-Reply-To: <12374@nixpkgs.nixlore.dev>
References: <12374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12374#issuecomment-171565459
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same hash as Travis does. Let me guess: you used `nix-prefetch-url` to get the hash because you didn't know that `fetchpatch` normalizes its output?
