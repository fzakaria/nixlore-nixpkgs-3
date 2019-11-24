From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Sun, 24 Nov 2019 08:47:13 +0000
Message-ID: <66254.rc349910144@nixpkgs.nixlore.dev>
In-Reply-To: <66254.rc349901759@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.rc349901759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349910144
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinydb/default.nix b/pkgs/development/python-modules/tinydb/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = version;
> +    sha256 = "02idbvrm8j4mwsjfkzy11f4png19k307p53s4qa2ifzssysxpb96";
> +  };
> +
> +  checkInputs = [
> +    pytest
> +    pytestcov
> +    pytestrunner

Damn, saw that just after I pushed the latest commit. I'll just leave `doCheck` in for now, I'll clean it up if this PR needs another commit.
