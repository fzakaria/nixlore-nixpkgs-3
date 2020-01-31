From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: init at 2.1.1
Date: Fri, 31 Jan 2020 07:52:46 +0000
Message-ID: <78915.c580624807@nixpkgs.nixlore.dev>
In-Reply-To: <78915@nixpkgs.nixlore.dev>
References: <78915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78915#issuecomment-580624807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind squashing?
```
git reset HEAD^
git add pkgs/
git commit --amend --no-edit
git push .. .. --force
```
