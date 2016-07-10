From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] KDE Plasma 5.7 and KDE Frameworks 5.24
Date: Sun, 10 Jul 2016 17:15:36 +0000
Message-ID: <16838.c231599873@nixpkgs.nixlore.dev>
In-Reply-To: <16838@nixpkgs.nixlore.dev>
References: <16838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16838#issuecomment-231599873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! It seems the hash of `i-score` is wrong. Now because you update some of its dependencies Nox tests whether `i-score` still builds but fails, becaus of the wrong hash. This is not your fault.
