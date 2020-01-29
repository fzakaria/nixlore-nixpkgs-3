From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:45:23 +0000
Message-ID: <78772.rc372500684@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372500684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    pushd $out && eval "stestr run" && popd
> +  '';
> +
> +  meta = {
> +    description = "High performance simulators for Qiskit";
> +    homepage = "https://github.com/QISKit/qiskit-aer";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [];

please add yourself as maintainer
