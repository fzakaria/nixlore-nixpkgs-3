From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: init at 4.4.0.r1
Date: Tue, 19 Mar 2019 03:47:54 +0000
Message-ID: <57859.rc266722645@nixpkgs.nixlore.dev>
In-Reply-To: <57859.rc266535244@nixpkgs.nixlore.dev>
References: <57859@nixpkgs.nixlore.dev> <57859.rc266535244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57859#discussion_r266722645
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeBuildInputs = with python27Packages; [
> +    dbus-python
> +    distutils_extra
> +    gobjectIntrospection
> +    gnome3.defaultIconTheme
> +    pygtk
> +    intltool

Is there anything else to be done before this thread is resolved?
