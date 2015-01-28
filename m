From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'target' parameter for GRUB installation chain
Date: Wed, 28 Jan 2015 03:29:57 +0000
Message-ID: <5994.c71775347@nixpkgs.nixlore.dev>
In-Reply-To: <5994@nixpkgs.nixlore.dev>
References: <5994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5994#issuecomment-71775347
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis failed due to a build timeout, so it can be safely disregarded.

I have tested this change locally on my BIOS machine and everything is working as it was before, and everything looks good to me. This also only causes grub to rebuild.

I'd like a second opinion before merging, just to be safe, so I've marked this as feedback-requested.
