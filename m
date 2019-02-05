From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: init vim-prettier
Date: Tue, 05 Feb 2019 16:08:43 +0000
Message-ID: <55242.c460696739@nixpkgs.nixlore.dev>
In-Reply-To: <55242@nixpkgs.nixlore.dev>
References: <55242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55242#issuecomment-460696739
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd look at how other plugins do it--there are a few IIRC.

This can be done on a follow-up (if at all), don't mean to block this
for that reason :).

On Mon, 04 Feb 2019 21:54:42 -0800, Zach Coyle <notifications@github.com> wrote:
> The `prettier` devs' recommendation is to use a version that is installed as part of a project's npm dependencies, as the formatting is not necessarily consistent between versions. That being said, I think that pulling it in here would be ideal as a fallback, but I'm not sure how to get `prettier` into the path from here.
>
>
> --
> You are receiving this because you commented.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/55242#issuecomment-460522238Non-text part: text/html
