From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python scikitlearn: fails to build since openblas update
Date: Fri, 13 Nov 2015 17:07:32 +0000
Message-ID: <10983.c156489897@nixpkgs.nixlore.dev>
In-Reply-To: <10983@nixpkgs.nixlore.dev>
References: <10983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10983#issuecomment-156489897
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took master and reverted 3d87c5f9c3104739c5c47c2d387101afba2b0089 and the segmentation fault did not occur. Let's see what upstream thinks about this.

For now scikitlearn can be fixed by overriding openblas to 0.2.14.
