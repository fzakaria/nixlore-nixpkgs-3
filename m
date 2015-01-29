From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: help2man seems to be broken
Date: Thu, 29 Jan 2015 12:17:22 +0000
Message-ID: <5988.c72015041@nixpkgs.nixlore.dev>
In-Reply-To: <5988@nixpkgs.nixlore.dev>
References: <5988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5988#issuecomment-72015041
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll try to have a deeper look into it at the weekend, but from your fix it seems to me like `--help` is printed to stderr and therefore help2man fails.
