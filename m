From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: Add "doc" output to contain HTML documentation
Date: Sun, 09 Dec 2018 11:02:56 +0000
Message-ID: <51776.c445527917@nixpkgs.nixlore.dev>
In-Reply-To: <51776@nixpkgs.nixlore.dev>
References: <51776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51776#issuecomment-445527917
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does need to be conditional, or otherwise the build of 1.0.2 fails with
a “did not produce output” error 😐

On Sun, Dec 9, 2018 at 3:01 AM Jörg Thalheim <notifications@github.com>
wrote:

> Does this need to be conditional? We could add the doc output even
> unconditional.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/51776#issuecomment-445527826>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ABB3hWsPfnoA-AbjuzcGSE3Z8NQGSgwDks5u3O2ZgaJpZM4ZKCZR>
> .
>
