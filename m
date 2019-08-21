From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Wed, 21 Aug 2019 21:23:30 +0000
Message-ID: <52939.rc316409432@nixpkgs.nixlore.dev>
In-Reply-To: <52939.rc315859097@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.rc315859097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r316409432
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    substituteInPlace tests/test_summary.py --replace test_histogram_doane  _skip_test_histogram_doane
> +    substituteInPlace tests/test_summary.py --replace test_histogram_fd _skip_test_histogram_fd
> +
> +    substituteInPlace tests/test_visdom.py --replace test_TorchVis _skip_test_TorchVis
> +    substituteInPlace tests/test_onnx_graph.py --replace test_onnx_graph _skip_test_onnx_graph
> +    '';
> +
> +  meta = {

@mmahut done, Borg is finally pleased, too.
