From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: disable patch chromium-gn-bootstrap-r14 for version 62
Date: Wed, 11 Oct 2017 10:04:23 +0000
Message-ID: <29941.r68549648@nixpkgs.nixlore.dev>
In-Reply-To: <29941@nixpkgs.nixlore.dev>
References: <29941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29941#pullrequestreview-68549648
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I fail to see how your patch should make any functional difference, except for disable the warning about outdated patches. Indeed, chromium and chromiumBeta's patch phase currently work for me. chromiumDev's (`63`) `-r19` patch doesn't apply, but that is a different issue.
