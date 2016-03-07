From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 16.03-beta tag isn't picked up by git describe
Date: Mon, 07 Mar 2016 15:24:55 +0000
Message-ID: <13737.c193297175@nixpkgs.nixlore.dev>
In-Reply-To: <13737@nixpkgs.nixlore.dev>
References: <13737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13737#issuecomment-193297175
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if I merge that tag to recent master (without letting files change), I get:

```
$ git describe
16.03-beta-417-g53b96a9
```

I just wonder if it might have some unexpected consequence for some other use case for these tags, so that's why I ask.
