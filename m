From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow overriding SSL library in Erlang
Date: Sun, 21 Jul 2019 17:57:04 +0000
Message-ID: <65233.rc305629056@nixpkgs.nixlore.dev>
In-Reply-To: <65233.patch.a780caacfaa2@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev> <65233.patch.a780caacfaa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233#discussion_r305629056
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -16,6 +16,7 @@
>  , enableThreads ? true
>  , enableSmpSupport ? true
>  , enableKernelPoll ? true
> +, ssl ? openssl,

```suggestion
, ssl ? openssl
```
We put the commas in front.
