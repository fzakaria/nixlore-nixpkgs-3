From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Tue, 31 Mar 2020 20:13:02 +0000
Message-ID: <83597.r385068905@nixpkgs.nixlore.dev>
In-Reply-To: <83597@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#pullrequestreview-385068905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

doesn't build for me
```
builder for '/nix/store/6vvwnrfrlzk2qlvv00rcqy4i6jx8mymq-dgedit.drv' failed with exit code 1; last 10 log lines:
  fatal: unable to connect to git.drumgizmo.org:
  git.drumgizmo.org[0: 212.178.176.2]: errno=Connection refused

  fatal: unable to connect to git.drumgizmo.org:
  git.drumgizmo.org[0: 212.178.176.2]: errno=Connection refused

  fatal: unable to connect to git.drumgizmo.org:
  git.drumgizmo.org[0: 212.178.176.2]: errno=Connection refused

  Unable to checkout refs/tags/v0.10.0 from git://git.drumgizmo.org/dgedit.git/.
```
