From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] openssh: clean up and move to by-name
Date: Wed, 30 Dec 2026 06:36:15 +0000
Message-ID: <608718.c8212484504@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718#issuecomment-8212484504
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.11
git worktree add -d .worktree/backport-608718-to-staging-26.11 origin/staging-26.11
cd .worktree/backport-608718-to-staging-26.11
git switch --create backport-608718-to-staging-26.11
git cherry-pick -x 3b997b79750a6250898d0ab8913103bf0e5c3ce9 ca8064ecdbf4ab124147aa719a357a2a3f8ec73e 422911a5653dd4d43cbd8e9f42f04f51f20556c8 7c2a551159cfa55d241cbcc23d72759ec9a3debb d36cc69c564409054c8e55635b116ada9e0b15a4 889eb986e3c3117f66e5ee885e2c306f3041ee41 e14136133c2a49520d0045f151a0faa49858aa62 d584daf328911bcb747d399397fe4715e10be29f bb0406d6747b3b7a4da6fb21f287f1cc04189112 57109de3371b3bfa07e2f7df22b3ed83b95d252d b4876b5722e4a1e8547b442f275b5a9f98ac8096 528a90c3243df79a6a1ba243789f790046690309 2749c2a0b4fa78fc71221eaa615acdd13685f8aa 8a7b1a6c4ffc89975c96dbf743a02d8d6c77af9d ef3c0d97ef8d4992cf79ee1908353414144f04c0
```
