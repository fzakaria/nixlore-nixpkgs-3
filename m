From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add example and update description
Date: Sun, 24 May 2020 19:43:10 +0000
Message-ID: <88744.rc429668547@nixpkgs.nixlore.dev>
In-Reply-To: <88744.rc429666918@nixpkgs.nixlore.dev>
References: <88744@nixpkgs.nixlore.dev> <88744.rc429666918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88744#discussion_r429668547
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -69,11 +69,22 @@ in
>        extraOpts = mkOption {
>          type = types.attrs;
>          description = ''
> -          Extra chromium policy options, see
> -          <link xlink:href="https://www.chromium.org/administrators/policy-list-3">https://www.chromium.org/administrators/policy-list-3</link>
> -          for a list of avalible options
> +          Extra chromium policy options, see available options at
> +          <link xlink:href="https://cloud.google.com/docs/chrome-enterprise/policies/">https://cloud.google.com/docs/chrome-enterprise/policies/</link>.

good idea! check the latest version

i also added a comment about the policies that would have saved me an hour of debugging
