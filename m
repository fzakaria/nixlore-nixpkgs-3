From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 15:00:11 +0000
Message-ID: <50302.rc233072206@nixpkgs.nixlore.dev>
In-Reply-To: <50302.rc233004208@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev> <50302.rc233004208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#discussion_r233072206
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/test.c b/pkgs/build-support/libredirect/test.c
> @@ -55,5 +55,5 @@ int main(void)
>      /* If all goes well, this is never reached because test_execv() replaces
>       * the current process.
>       */
> -    return 0;
> +    return 1;

alright, I'll drop this commit before merging
