From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixcloud.email:_a_simple_yet_powerful_abstracti?= =?utf-8?q?on_for_a_basic_mailser=E2=80=A6?=
Date: Thu, 19 Oct 2017 11:07:17 +0000
Message-ID: <29366.c337875327@nixpkgs.nixlore.dev>
In-Reply-To: <29366@nixpkgs.nixlore.dev>
References: <29366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29366#issuecomment-337875327
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin using a third party repository with `disabledModules` over using a nixpkgs branch is IMHO tricky to maintain as nixpkgs updates for 'replaced modules' won't show up in `git diff`. do you have a good workflow for that as well? 

another workflow would be to use a third party repository which is importet and a nixpkgs branch with patches in it. but i can't imagine someone would want to use that since the overhead in debugging is overwhelming. that is also the reason why we as the the nixos community merged `nixpkgs` and `nixos` into one repository.

@eqyiel we are about to release our email source code among a few other cool things but we have to find a 'easy to use' solution for the problem stated above first.
