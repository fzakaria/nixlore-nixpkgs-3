From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] abi-compliance-checker: init at 2.3
Date: Sun, 07 Oct 2018 19:32:26 +0000
Message-ID: <47408.c427680137@nixpkgs.nixlore.dev>
In-Reply-To: <47408@nixpkgs.nixlore.dev>
References: <47408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47408#issuecomment-427680137
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could you fixup the code review changes into their respective commits?

ie:
```
git reset HEAD^
git add -p
git commit --fixup=<respective-commit>
git add -p
git commit --fixup=<respective-commit>
git rebase --autosquash master
```
