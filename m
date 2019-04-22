From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HTTPS urls
Date: Mon, 22 Apr 2019 18:36:57 +0000
Message-ID: <60010.rc277387915@nixpkgs.nixlore.dev>
In-Reply-To: <60010.rc277387215@nixpkgs.nixlore.dev>
References: <60010@nixpkgs.nixlore.dev> <60010.rc277387215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60010#discussion_r277387915
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/unoconv/unoconv-python3.patch b/pkgs/tools/text/unoconv/unoconv-python3.patch
> @@ -360,7 +360,7 @@ index 30e6706..f72cf08 100755
>  -        print >>sys.stderr, "       http://github.com/dagwieers/unoconv/issues"
>  +        print("unoconv: Cannot find a suitable office installation on your system.", file=sys.stderr)
>  +        print("ERROR: Please locate your office installation and send your feedback to:", file=sys.stderr)
> -+        print("       http://github.com/dagwieers/unoconv/issues", file=sys.stderr)
> ++        print("       https://github.com/dagwieers/unoconv/issues", file=sys.stderr)

I decided to keep it in anyways, doesn't hurt if it's part of the "addition" in the patch :D (And we all know that GitHub does HTTPS)
