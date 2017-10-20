From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer can't find urllib3
Date: Fri, 20 Oct 2017 07:46:56 +0000
Message-ID: <30596.c338131968@nixpkgs.nixlore.dev>
In-Reply-To: <30596@nixpkgs.nixlore.dev>
References: <30596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30596#issuecomment-338131968
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I should add urllib3 to pythonPath then ?

2017-10-20 16:38 GMT+09:00 Frederik Rietdijk <notifications@github.com>:

> The reason it cannot find urllib3 is because dependencies of the items in
> pythonPath are not included. That's because the Python setup hook doesn't
> recurse.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/30596#issuecomment-338129961>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOog5U4H7nZeJiZfp1rtZeiHwxmY-ks5suE36gaJpZM4QAH6L>
> .
>
