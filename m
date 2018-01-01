From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: pdf-tools binary server no longer installed
Date: Mon, 01 Jan 2018 20:59:54 +0000
Message-ID: <28468.c354676384@nixpkgs.nixlore.dev>
In-Reply-To: <28468@nixpkgs.nixlore.dev>
References: <28468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28468#issuecomment-354676384
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pdf-tools` has been working continuously for me for the last year and a half using the nixpkgs master branch refreshed every few days during most of that time, and it is working just fine at present:
```
  /nix/store/l2dpacm5hcsf6sv57q9rqzd7p1ch5p0a-emacs-pdf-tools-0.80/share/emacs/site-lisp/elpa/pdf-tools-0.80:
  total used in directory 1388 available 50371596
  dr-xr-xr-x 1 root root    846 Dec 31  1969 .
  dr-xr-xr-x 1 root root     28 Dec 31  1969 ..
  -r-xr-xr-x 2 root root 452216 Dec 31  1969 epdfinfo
```
