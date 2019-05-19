From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicity: enable tests
Date: Sun, 19 May 2019 13:56:00 +0000
Message-ID: <60956.c493759483@nixpkgs.nixlore.dev>
In-Reply-To: <60956@nixpkgs.nixlore.dev>
References: <60956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60956#issuecomment-493759483
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really in favor of enabling tests that are 1) likely to break; 2); slow; 3) require bunch of patches that make it harder to maintain the package.
