From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mark long-failing packages broken for 18.09 (2)
Date: Fri, 21 Sep 2018 15:24:12 +0000
Message-ID: <47108.c423572186@nixpkgs.nixlore.dev>
In-Reply-To: <47108@nixpkgs.nixlore.dev>
References: <47108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47108#issuecomment-423572186
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, looks like I was even involved in fixing the build failure, [back in May](https://github.com/acl2/acl2/commit/f2754b4c9d1426e99277def897223df54b878ec8#diff-9a51e23c47fa1489979221f314272e1aR195)... my memory must be failing :P I should have cut a 8.0.post.2018.05.09 back then.

About GitHub releases/tags, one needs to check [acl2-devel/acl2-devel](https://github.com/acl2-devel/acl2-devel/releases), which is the repository mentioned in the nix derivation, rather than [acl2/acl2](https://github.com/acl2/acl2/releases) (yeah it's confusing). I'll sync git tags between the two repos soon.
