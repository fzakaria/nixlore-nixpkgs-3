From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-modules/generated: regen for formatting, luv -> 1.28
Date: Tue, 21 May 2019 04:41:25 +0000
Message-ID: <61561.c494236797@nixpkgs.nixlore.dev>
In-Reply-To: <61561@nixpkgs.nixlore.dev>
References: <61561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61561#issuecomment-494236797
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 20 May 2019 21:06:57 -0700, Matthieu Coudron <notifications@github.com> wrote:
> weird it didn't appear before, is that a new thing in libuv ? I skipped over this as I thought it was darwin specific but it's for linux as well. I will have a look, check that it's fine with neovim and merge

Perfect, thank you!

I seem to recall that yes this is a new problem from the update
and not a latent problem otherwise exposed or something.

(I think they did a bit of build-system reworking :))

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/61561#issuecomment-494231574Non-text part: text/html
