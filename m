From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: disable parallelBuilding to avoid non-deterministic failure
Date: Sat, 19 May 2018 06:44:13 +0000
Message-ID: <40717.c390384211@nixpkgs.nixlore.dev>
In-Reply-To: <40717@nixpkgs.nixlore.dev>
References: <40717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40717#issuecomment-390384211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to keep the `= false;` line with comment (like this PR does), as accidental addition elsewhere in the attrset will be caught.
