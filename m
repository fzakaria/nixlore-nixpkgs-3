From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Structured patches
Date: Thu, 14 May 2020 17:37:34 +0000
Message-ID: <39392.c628784326@nixpkgs.nixlore.dev>
In-Reply-To: <39392@nixpkgs.nixlore.dev>
References: <39392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-628784326
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. In discussions, I received an argument that patches do not need a description - "because what patch does is self-evident". This argument expects everyone to knows all programming languages and all subsystems and all patches and what upstream bug patch used to solve, so gave a logical refute proof of this argument.

For me that some people are not describing what patches are about - is very ignorant behavior.

2. Mandatory description of what patch is about/or upstream issue/PR (as I put as an argument in [above comment](https://github.com/NixOS/nixpkgs/issues/39392#issuecomment-394151197)

3. Commenting a patch is the strongest argument now, because [krank](https://github.com/guibou/krank) util now allows to autotrack status of mentioned issue/PR, are they relevant (open). So - patch relevance can now be **automatically** tracked, if they have a description. That is also an important feature for automatically tracking security patches.
