From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Fri, 13 Sep 2019 17:11:43 +0000
Message-ID: <66496.c531318391@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-531318391
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb, can you explain the reasoning behind your opposition some more?

To me, including the most recent patch versions of a few recent minor version (as we have it now) seems ideal. I think it's quite common that users will need different versions, and rather than have multiple ad hoc implementations of a generic builder, I think it would be better to have an "official" one. I also don't see a problem with include some known version/hash attrsets, especially those supported by kops, EKS, AKS, etc.

If the community at large is opposed to this, I suppose I'll just keep it in my nur-packages.
