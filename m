From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add xpra display-manager
Date: Mon, 05 Dec 2016 15:08:12 +0000
Message-ID: <20904.c264877914@nixpkgs.nixlore.dev>
In-Reply-To: <20904@nixpkgs.nixlore.dev>
References: <20904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20904#issuecomment-264877914
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this variable should be added in user environment variables, as
this is runtime environment speciffic? or at least somehow make it optional.

On Mon, Dec 5, 2016, 3:03 PM Bjørn Forsman <notifications@github.com> wrote:

> @offlinehacker <https://github.com/offlinehacker>: Have you tested that
> this does not break simple xpra shadow ssh:myserver? I have to ask,
> because you are removing XPRA_LOG_DIR which I explicitly added in 6d48539
> <https://github.com/NixOS/nixpkgs/commit/6d48539fdb25b0bf2772352614707a9f23628e7e>
> to make xpra run.
>
> Btw, what does the xpra module give beyond xpra shadow ...?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/20904#issuecomment-264861549>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAjvS_I_IcjwtulSXNRhEb6Y0G_PyKzDks5rFBnAgaJpZM4LDtKh>
> .
>
