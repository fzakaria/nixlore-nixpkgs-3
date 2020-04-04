From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Sat, 04 Apr 2020 21:54:05 +0000
Message-ID: <84008.c609094115@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-609094115
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 20-04-04 12:42:52, Vincent Ambo wrote:
>> So if we'd move `notmuch-emacs-mua` to a separate `emacs` output and add some release notes explaining it now needs to be obtained from the `notmuch.emacs` output, this should be fine.
>
>If you're splitting it, then the Emacs client itself should also be moved to that output to avoid confusion.

You mean `$out/share/emacs`, right?

I don't see any other emacs-related things in `$out`…
