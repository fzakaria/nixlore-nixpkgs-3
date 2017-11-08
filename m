From: "stanislav-brabec" <stanislav-brabec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All bzip2 src URLs are 404
Date: Wed, 08 Nov 2017 17:56:29 +0000
Message-ID: <31396.c342900842@nixpkgs.nixlore.dev>
In-Reply-To: <31396@nixpkgs.nixlore.dev>
References: <31396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31396#issuecomment-342900842
X-GitHub-Login: stanislav-brabec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I released the original bzip2 patches, I did not expect that upstream will ignore it and development will stop.

Now it seems that it will forever remain only a downstream modification.

If it makes change for you, I can return old packages back to the top directory, and create new "for_upstream" tarball. It would be named 1.0.6.0.2.

But some re-organization is required, as original for_downstream patches were not versioned.
