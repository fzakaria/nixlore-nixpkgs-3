From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs overrides user-set colors
Date: Sun, 31 Jan 2016 02:00:09 +0000
Message-ID: <12704.c177357628@nixpkgs.nixlore.dev>
In-Reply-To: <12704@nixpkgs.nixlore.dev>
References: <12704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12704#issuecomment-177357628
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One workaround:

```
;; For the end of .emacs
(setq default-frame-alist nil)
```

Investigation proceeding.
