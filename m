From: "jaspermayone" <jaspermayone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gh-teacher, gh-student: init at 1.47.0
Date: Mon, 21 Sep 2026 04:36:22 +0000
Message-ID: <561754.rc4059288611@nixpkgs.nixlore.dev>
In-Reply-To: <561754.rc4059283497@nixpkgs.nixlore.dev>
References: <561754@nixpkgs.nixlore.dev> <561754.rc4059283497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561754#discussion_r4059288611
X-GitHub-Login: jaspermayone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921043622.JnfiTZFXy17l96idPPa6x9qCzP73oUeQslq-xuvkvgY@z>

> diff --git a/pkgs/by-name/gh/gh-student/package.nix b/pkgs/by-name/gh/gh-student/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # The foundation50/gh-student repo only carries the release artifacts; the
> +  # source lives in the classroom50 monorepo under cli/gh-student.
> +  src = fetchFromGitHub {
> +    owner = "foundation50";
> +    repo = "classroom50";
> +    tag = "cli-v${finalAttrs.version}";
> +    hash = "sha256-tHv8jgzp6oFbUMpiFQR6iKnuN0/Vq+CGdTLrvGx5xkU=";
> +  };

good call! ty!
