From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Tue, 28 May 2019 09:18:24 +0000
Message-ID: <55973.c496435400@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-496435400
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I fear too so my current idea is to proceed with caution and 1) don't expose the implementation 2)  look at bubblewrap's code to see if it's hackable enough.

On May 28, 2019 12:13:58 PM GMT+03:00, Yegor Timoshenko <notifications@github.com> wrote:
>It's just that I worry that we might need to switch back at some point,
>if we ever need anything bubblewrap doesn't implement. If we were to
>expose bubblewrap options, we will never be able to change underlying
>implementation without breaking reverse compat.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/55973#issuecomment-496433818

--
Nikolay.
