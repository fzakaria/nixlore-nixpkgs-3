From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: security update
Date: Thu, 19 Mar 2015 19:37:00 +0000
Message-ID: <6903.c83734654@nixpkgs.nixlore.dev>
In-Reply-To: <6903@nixpkgs.nixlore.dev>
References: <6903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6903#issuecomment-83734654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a little surprised to see the vulnerable version in there, but I didn't want to step in to fix bitcoin, so I didn't want to break it at least.

~~Also, this update has been reclassified as "high-severity", so maybe bundling it with a full stdenv rebuild isn't ideal, but less load on Hydra is good as well.~~
