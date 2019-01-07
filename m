From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: Un-remove some test data
Date: Mon, 07 Jan 2019 08:34:12 +0000
Message-ID: <53479.c451858702@nixpkgs.nixlore.dev>
In-Reply-To: <53479@nixpkgs.nixlore.dev>
References: <53479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53479#issuecomment-451858702
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, that’s fair, though so is `pipes.quote` in Python 2, which also used
by real code. To be clear: if NixOS/nixpkgs wants to remove this or other
stuff from the Python standard library, that’s a choice that can be made -
I was just clarifying that this wasn’t some third party project with an
error, but a choice that was made by us 😃

On Mon, Jan 7, 2019 at 12:28 AM Frederik Rietdijk <notifications@github.com>
wrote:

> asyncio.test_utils is undocumented and not part of the public API as far
> as I know.
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/53479#issuecomment-451857280>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ABB3hcRGVyzOUarnRcCuMYeuXetk-zLvks5vAwUpgaJpZM4ZyRJR>
> .
>
