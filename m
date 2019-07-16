From: "NefixEstrada" <NefixEstrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chronograf: init at 1.7.11
Date: Tue, 16 Jul 2019 12:19:24 +0000
Message-ID: <64703.c511791981@nixpkgs.nixlore.dev>
In-Reply-To: <64703@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703#issuecomment-511791981
X-GitHub-Login: NefixEstrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I also edited the 2 commits previous than the one mines. I'm not really sure how this happened. Sorry for adding everyone to the conversation.

Other than that, I separated the maintainers commit and squashed the other to into a single commit. Should I try to do the same without modifying those commits? If so, could someone give me a hand? Thanks!

(Commands I've executed)
```sh
git rebase -i HEAD~2
git reset HEAD^
git add maintainers/maintainer-list.nix
git commit
git add .
git commit
git rebase --continue
git push --force
```
