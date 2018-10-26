From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: 2.14 -> 2.15
Date: Fri, 26 Oct 2018 13:53:14 +0000
Message-ID: <49134.r168833583@nixpkgs.nixlore.dev>
In-Reply-To: <49134@nixpkgs.nixlore.dev>
References: <49134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49134#pullrequestreview-168833583
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code runs fine. I do have an issue with one site, where urlwatch fails with
```
('Received response with content-encoding: gzip, but failed to decode it.', error('Error -3 while decompressing data: incorrect header check',))
```
but this has been the case for some time even with urlwatch 2.14, so it's not a blocker AFAIC.

Reviewed-by: 4z3 <4z3@users.noreply.github.com>
