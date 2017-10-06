From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-wrapper: add `--no-assert` to skip assertExecutable()
Date: Fri, 06 Oct 2017 17:50:47 +0000
Message-ID: <30161.c334825411@nixpkgs.nixlore.dev>
In-Reply-To: <30161@nixpkgs.nixlore.dev>
References: <30161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30161#issuecomment-334825411
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I'm not sure the name is ideal as it doesn't make it very clear what the flag changes
- There is no way of wrapping a program with `--add-flags --no-assert` without also triggering the no-assert behaviour

Other than that, LGTM.
