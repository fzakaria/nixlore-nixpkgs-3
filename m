From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Thu, 15 Nov 2018 02:37:00 +0000
Message-ID: <46852.c438895228@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-438895228
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, especially since we've seen this for a few versions now.
If nothing else I bet they can tell us something useful without
much trouble :).

On Wed, 14 Nov 2018 17:41:14 -0800, Andreas Rammhold <notifications@github.com> wrote:
> We should probably open an issue with sqlalchemy? I think the behaviour might be undefined in this case. The first element of the tuple could be either value. If I am wrong then we still have an sqlite issue…
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-438884511Non-text part: text/html
