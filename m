From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: extend PATH and LD_LIBRARY_PATH
Date: Sat, 25 May 2019 09:05:53 +0000
Message-ID: <62040.c495891231@nixpkgs.nixlore.dev>
In-Reply-To: <62040@nixpkgs.nixlore.dev>
References: <62040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62040#issuecomment-495891231
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes. No `--pure` flag for now but buildFHSUserEnv isn't generally suited for isolation.

On May 25, 2019 12:01:40 PM GMT+03:00, "Jörg Thalheim" <notifications@github.com> wrote:
>I mean that a `nix-shell` environment would also keep `PATH` unmodified
>unless the `--pure` flag is used.
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/62040#issuecomment-495890636

--
Nikolay.
