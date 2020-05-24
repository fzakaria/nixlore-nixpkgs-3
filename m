From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add example and update description
Date: Sun, 24 May 2020 19:23:48 +0000
Message-ID: <88744.rc429666918@nixpkgs.nixlore.dev>
In-Reply-To: <88744.patch.297c2651137f@nixpkgs.nixlore.dev>
References: <88744@nixpkgs.nixlore.dev> <88744.patch.297c2651137f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88744#discussion_r429666918
X-GitHub-Login: puzzlewolf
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

I was intrigued that the link goes to information about chrome, not chromium. Maybe explain in a comment?
