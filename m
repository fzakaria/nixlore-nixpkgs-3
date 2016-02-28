From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cide fails execute
Date: Sun, 28 Feb 2016 19:13:33 +0000
Message-ID: <13553.c189924142@nixpkgs.nixlore.dev>
In-Reply-To: <13553@nixpkgs.nixlore.dev>
References: <13553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13553#issuecomment-189924142
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome report :)

Can you give me the output of:

```
$ env | grep GEM
```

Also try to run with `unset GEM_PATH; cide`. I think the rubygem wrappers need a bit of re-thinking.
