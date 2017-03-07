From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why can't Linux be built remotely?
Date: Tue, 07 Mar 2017 22:21:38 +0000
Message-ID: <16263.c284879327@nixpkgs.nixlore.dev>
In-Reply-To: <16263@nixpkgs.nixlore.dev>
References: <16263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16263#issuecomment-284879327
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would propose the error message indicate the features it requires:

```
"a ‘%1%’ with the features ‘foo’, ‘bar’, ‘baz’ is required to build"
```

as a hint to the resolution.
