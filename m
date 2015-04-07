From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cairo: Build fails due to hash mismatch of fix-racket.diff (nixos master)
Date: Tue, 07 Apr 2015 09:45:17 +0000
Message-ID: <7229.c90489217@nixpkgs.nixlore.dev>
In-Reply-To: <7229@nixpkgs.nixlore.dev>
References: <7229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7229#issuecomment-90489217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this was fine. You could hardly know I was updating cairo (the work wasn't in the main repo, and maybe not even on my github account), and I also didn't know there was a problem with the patch.  

As an alternative workaround, you might want to pick the updating patch 4247ab207.

```
curl https://github.com/NixOS/nixpkgs/commit/4247ab2076236.patch | git am
```
