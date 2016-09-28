From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: only enable the service if needed
Date: Wed, 28 Sep 2016 12:02:07 +0000
Message-ID: <19038.c250147348@nixpkgs.nixlore.dev>
In-Reply-To: <19038@nixpkgs.nixlore.dev>
References: <19038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19038#issuecomment-250147348
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But yes, having some way to have the unit not to enter failed state if kernel auditing is off (not compiled in or forced off via `audit=0`) would be nice.
