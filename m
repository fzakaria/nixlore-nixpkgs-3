From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Fix callout reference in appimagetools
Date: Thu, 23 Jan 2020 19:09:57 +0000
Message-ID: <78379.rc370302487@nixpkgs.nixlore.dev>
In-Reply-To: <78379.patch.65ff43e8662f@nixpkgs.nixlore.dev>
References: <78379@nixpkgs.nixlore.dev> <78379.patch.65ff43e8662f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78379#discussion_r370302487
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.xml b/doc/builders/images/appimagetools.xml
> @@ -80,7 +80,7 @@ appimageTools.wrapType2 { # or wrapType1
>       <varname>src</varname> specifies the AppImage file to extract.
>      </para>
>     </callout>
> -   <callout arearefs='ex-appimageTools-wrapping-2'>

It isn't a think I'm asking you to change, just something that crossed my mind. A great thing about these callouts is that they aren't inherently numbered. Concretely, these could be named `ex-appimageTools-wrapping-name`, `ex-appimageTools-wrapping-src`, `ex-appimageTools-wrapping-extraPkgs` and reduce the likelihood of mixing them up at reference time :)
