From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Wed, 09 Dec 2015 21:51:23 +0000
Message-ID: <11557.c163405529@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163405529
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a lawyer, and have relatively little to say in the matter. I just wanted to comment that it is worth looking at how the Apache software foundation and the Openstack projects handle this issue, as a basis for comparison.

One thing that Openstack does is to generate an AUTHORS file listing all contributors based on git history at the time of creation of any source tarballs and release artifacts. Keeping it up to date in git turns out to be tedious and results in a surprising number of merge conflicts, given that it's metadata that can be programmatically maintained.

Copyright assignment is another matter entirely and I am not qualified to comment there.
