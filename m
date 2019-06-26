From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetable: init at 1.0.6
Date: Wed, 26 Jun 2019 20:58:35 +0000
Message-ID: <63788.rc297864030@nixpkgs.nixlore.dev>
In-Reply-To: <63788.rc297818226@nixpkgs.nixlore.dev>
References: <63788@nixpkgs.nixlore.dev> <63788.rc297818226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63788#discussion_r297864030
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timetable/default.nix b/pkgs/applications/office/timetable/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    patchShebangs meson/post_install.py
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Plot out your own timetable for the week and organize it";
> +    homepage = "https://github.com/lainsce/timetable";
> +    maintainers = [ maintainers.kjuvi ] ++ pantheon.maintainers;
> +    license = licenses.gpl3Plus;

Well it says 2 or later so having either would be acceptable. This just makes it very clear about that condition. https://github.com/NixOS/nixpkgs/pull/63788#discussion_r297827639
