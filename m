From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrazer: 2.6.0 -> 2.7.0
Date: Mon, 03 Feb 2020 08:56:04 +0000
Message-ID: <78939.r352097092@nixpkgs.nixlore.dev>
In-Reply-To: <78939@nixpkgs.nixlore.dev>
References: <78939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78939#pullrequestreview-352097092
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind squashing the last commit into the first?

```
git rebase -i HEAD~3
# move the last line up one
# pick -> squash
# save
git push .. .. --force
```
