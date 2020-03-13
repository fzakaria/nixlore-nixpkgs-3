From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_suitesparse:_5.4.0_=E2=86=92_5.7.1_+_clean_up?=
Date: Fri, 13 Mar 2020 19:16:28 +0000
Message-ID: <82274.c598874816@nixpkgs.nixlore.dev>
In-Reply-To: <82274@nixpkgs.nixlore.dev>
References: <82274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82274#issuecomment-598874816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it make sense to have structural and functional changes in separate commits, not only for reviewing but also for making sense of it when blaming files. Otherwise the structural changes will overshadow the functional ones.
