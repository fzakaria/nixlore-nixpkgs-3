From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobetween: init at 0.7.0
Date: Fri, 17 Jan 2020 19:28:35 +0000
Message-ID: <77597.r344793932@nixpkgs.nixlore.dev>
In-Reply-To: <77597@nixpkgs.nixlore.dev>
References: <77597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77597#pullrequestreview-344793932
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM, but commits needs to be squashed https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches

```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
```
