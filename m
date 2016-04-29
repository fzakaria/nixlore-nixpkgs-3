From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03-beta tag isn't picked up by git describe
Date: Fri, 29 Apr 2016 02:22:17 +0000
Message-ID: <13737.c215612778@nixpkgs.nixlore.dev>
In-Reply-To: <13737@nixpkgs.nixlore.dev>
References: <13737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13737#issuecomment-215612778
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fixed:

```
$ git describe
16.03-185-g9413753
```
