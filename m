From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: patch with XSAs 533, 534, 536, 537, 538, 539, 540, 541, 548, 549, 550, 551 and 552
Date: Sun, 20 Dec 2026 06:37:39 +0000
Message-ID: <604076.c7882005512@nixpkgs.nixlore.dev>
In-Reply-To: <604076@nixpkgs.nixlore.dev>
References: <604076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604076#issuecomment-7882005512
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-604076-to-release-26.11 origin/release-26.11
cd .worktree/backport-604076-to-release-26.11
git switch --create backport-604076-to-release-26.11
git cherry-pick -x 2db6e7d2d33e50324fd918de5c3bf4e5fd61676d 00b47a32f55bf0755330487590353b15f24e8af5 d48dd572dbac6ef3773d8634915d1503b102ba6a 26ec395548c92fc27bb4e36c1a98bcc9f0c3beb4 5d081e6605f48b8c38990b7e0fe054bd5d3bdef3 223a55ea12f4910af70bd6b82b63e2ef63314ff2 c75e5923802a1e4b434f72aa7b88e81e3259b919 8fd3b8e88dfc4af40adbcebb4846c5ba88b1476d 8f72aa5647f9e7076b6f4ca669cca1e0b97aa0c0 717a6d79ced3f3a63c011157be129434874b8afc ad02f4533bd463b74a604267557343bd76dfb7a7 275d9e7b0eb84bc1e21d8989da6c8806ddd586c1 da1723d89c0a0c51857552562bc7d2de76c7cfe1
```
