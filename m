From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: Track owners and followers
Date: Thu, 14 Sep 2017 23:06:27 +0000
Message-ID: <29399.c329632724@nixpkgs.nixlore.dev>
In-Reply-To: <29399@nixpkgs.nixlore.dev>
References: <29399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29399#issuecomment-329632724
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am bit concerned with the maintainability of the indentation.

Is it possible to list paths twice? i.e.

```
=== Owners ===
lib/* @User1 @User2

===Followers===
lib/* @User3 @User4 @User5
```
