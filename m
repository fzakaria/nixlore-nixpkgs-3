From: "mythmon" <mythmon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: Add libxcb to build inputs
Date: Fri, 12 Aug 2016 16:53:03 +0000
Message-ID: <17700.c239499637@nixpkgs.nixlore.dev>
In-Reply-To: <17700@nixpkgs.nixlore.dev>
References: <17700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17700#issuecomment-239499637
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas Does this look right?

I tried using nox-review to test this, but I get the error

```
could not download ‘/nix/store/lzlfjjbj16n06gjrxb8b35f43bz68vkn-gst-plugins-base-0.10.36’ from any binary cache
```

Is there any way to get nox-review to use `--fallback`?
