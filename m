From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Tue, 08 Dec 2015 18:51:00 +0000
Message-ID: <11557.c162978818@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-162978818
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @dezgeg that a list of all authors is not very useful. What does this add over the Git history?

More problematic however is this change:

```
Copyright (c) 2003-2015 The NixOS contributors (see AUTHORS)
```

There is no legal entity called "The NixOS contributors", so it's not clear to me what the legal status of this is. Does this mean that anybody who ever made a commit is now a (co-)owner of the Nixpkgs copyright? And what does that mean? E.g., can any contributor then relicense Nixpkgs?
