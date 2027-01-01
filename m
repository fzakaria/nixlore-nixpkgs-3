From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: TLS recommendations updates
Date: Fri, 01 Jan 2027 10:43:15 +0000
Message-ID: <598618.c8279175996@nixpkgs.nixlore.dev>
In-Reply-To: <598618@nixpkgs.nixlore.dev>
References: <598618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598618#issuecomment-8279175996
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598618-to-release-26.11 origin/release-26.11
cd .worktree/backport-598618-to-release-26.11
git switch --create backport-598618-to-release-26.11
git cherry-pick -x f992b5677a57113309b5909b20c6482ff8a1ad8f b174b2d943de70ebcc1a8e0bd1de783ad9586aa2 e63c795db82ab53c2bcc9363615b9b97d450282e
```
