From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl creates duplicate uids
Date: Tue, 30 Aug 2016 15:36:49 +0000
Message-ID: <14148.c243481690@nixpkgs.nixlore.dev>
In-Reply-To: <14148@nixpkgs.nixlore.dev>
References: <14148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14148#issuecomment-243481690
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be some other edge cases, but now this issue yields:

```
warning: not applying UID change of user ‘user’ (1000 -> 1001)
```
