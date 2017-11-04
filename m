From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lame: prevent build failure from using outdated symbol list
Date: Sat, 04 Nov 2017 03:29:57 +0000
Message-ID: <31174.c341868618@nixpkgs.nixlore.dev>
In-Reply-To: <31174@nixpkgs.nixlore.dev>
References: <31174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31174#issuecomment-341868618
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 4 November 2017 9:54:43 am ACDT, Daiderd Jordan <notifications@github.com> wrote:
>hrm, that must be something recent
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/31174#issuecomment-341850850

@LnL7 I think lame was fine on Darwin before version 3.100, but mpv has never worked out of the box for me due to some dependency of libdrm failing (IIRC). I call it like this: https://github.com/eqyiel/dotfiles/blob/71e9616a15226b9ff101726b0c4345d7794e2c01/nix/.config/nixpkgs/darwin/config/environment.nix#L66
