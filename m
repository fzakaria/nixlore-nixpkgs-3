From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_networkmanager:_1.22.10_=E2=86=92_1.26.0?=
Date: Fri, 08 May 2020 20:54:28 +0000
Message-ID: <87286.c626016257@nixpkgs.nixlore.dev>
In-Reply-To: <87286@nixpkgs.nixlore.dev>
References: <87286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87286#issuecomment-626016257
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if you substituted it in the patch.

Though maybe removing the `required : false` would be even more reliable. Ideally, we would came up with a patch that can fail fast and be acceptable to upstream.
