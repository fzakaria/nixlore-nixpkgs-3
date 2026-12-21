From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tagstudio: init at 9.6.4
Date: Mon, 21 Dec 2026 01:27:39 +0000
Message-ID: <599571.rc4996103895@nixpkgs.nixlore.dev>
In-Reply-To: <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
References: <599571@nixpkgs.nixlore.dev> <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599571#discussion_r4996103895
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221012739.PABXYQq_B3yT1ZwdIP8zUJlincAy75hzyQOXTscMsUI@z>

> diff --git a/pkgs/by-name/ta/tagstudio/package.nix b/pkgs/by-name/ta/tagstudio/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest-mock
> +    pytest-qt
> +    pytest-xdist
> +    pytestCheckHook
> +    syrupy
> +    writableTmpDirAsHomeHook

_`writableTmpDirAsHomeHook` is top-level and not in python3Packages but that's fine_
