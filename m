From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: markdown syntax highlighting broken
Date: Fri, 03 Apr 2020 07:44:11 +0000
Message-ID: <83491.c608282834@nixpkgs.nixlore.dev>
In-Reply-To: <83491@nixpkgs.nixlore.dev>
References: <83491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83491#issuecomment-608282834
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Vim issue, not a NixOS issue, I noticed there's also no bug open on Vim's end. Could you try to clone `https://github.com/vim/vim` and run vim with:

```
env VIMRUNTIME=/path/to/vim-repo/runtime vim test.md
```
