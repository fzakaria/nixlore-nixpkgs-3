From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[RFC]_mkDerivation:_support_version_suffix,_whi?= =?utf-8?q?ch_is_part_of_derivation_nam=E2=80=A6?=
Date: Fri, 20 Dec 2019 19:32:51 +0000
Message-ID: <75813.c568059455@nixpkgs.nixlore.dev>
In-Reply-To: <75813@nixpkgs.nixlore.dev>
References: <75813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75813#issuecomment-568059455
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we please get rid of the dot stuff and use ISO-dates? calver looks like a BS standard, because it’s basically: “people use different things, so it’s fine to use whatever”. That’s counterproductive …
