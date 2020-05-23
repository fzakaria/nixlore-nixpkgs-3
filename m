From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tasks/network-interfaces.nix:_Enable_ip=5Fforwa?= =?utf-8?q?rding_for_ipv4_and_p=E2=80=A6?=
Date: Sat, 23 May 2020 14:55:50 +0000
Message-ID: <62671.c633070187@nixpkgs.nixlore.dev>
In-Reply-To: <62671@nixpkgs.nixlore.dev>
References: <62671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62671#issuecomment-633070187
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kfiz Please make this one single commit, and format the commit message properly. Also, the commit is missing a description on the *why*, as per `CONTRIBUTING.md`:

> In addition to writing properly formatted commit messages, it's important to include relevant information so other developers can later understand *why* a change was made. While this information usually can be found by digging code, mailing list/Discourse archives, pull request discussions or upstream changes, it may require a lot of work.

@brainrape I think the variant currently present in this PR is more readable.
