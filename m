From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.1.0
Date: Thu, 19 Sep 2019 08:03:40 +0000
Message-ID: <69074.rc326039231@nixpkgs.nixlore.dev>
In-Reply-To: <69074.patch.32144013c0e1@nixpkgs.nixlore.dev>
References: <69074@nixpkgs.nixlore.dev> <69074.patch.32144013c0e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69074#discussion_r326039231
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix b/pkgs/servers/monitoring/buildkite-agent-metrics/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "A command-line tool (and Lambda) for collecting Buildkite agent metrics";
> +    homepage = "https://github.com/buildkite/buildkite-agent-metrics";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Are you not willing to be a maintainer for this software? there is a push to try and reduce the number of unmaintained packages in nixpkgs
