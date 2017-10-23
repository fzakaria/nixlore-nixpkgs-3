From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unified-remote: init at 3.6.0.745
Date: Mon, 23 Oct 2017 13:13:43 +0000
Message-ID: <30668.rc146259119@nixpkgs.nixlore.dev>
In-Reply-To: <30668@nixpkgs.nixlore.dev>
References: <30668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30668#discussion_r146259119
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -567,6 +567,7 @@
>        kanboard = 281;
>        pykms = 282;
>        kodi = 283;
> +      uinput = 284;

Is there a reason to assign a fixed uid?
