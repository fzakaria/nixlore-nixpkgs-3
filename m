From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add gitlab and gitlab-shell.
Date: Sat, 13 Dec 2014 15:13:07 +0000
Message-ID: <4796.c66879342@nixpkgs.nixlore.dev>
In-Reply-To: <4796@nixpkgs.nixlore.dev>
References: <4796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4796#issuecomment-66879342
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's therubyracer which needs libv8. 

https://github.com/cowboyd/libv8/tree/3.11#bring-your-own-v8 says we could use this:

```
gem install libv8 -- --with-system-v8
```

I'm out for today bad timing :( but will check when back tomorrow.
