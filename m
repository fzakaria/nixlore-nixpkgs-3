From: "craigem" <craigem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildkite-agent-metrics: init at 5.1.0
Date: Fri, 20 Sep 2019 00:08:24 +0000
Message-ID: <69074.rc326429364@nixpkgs.nixlore.dev>
In-Reply-To: <69074.rc326039231@nixpkgs.nixlore.dev>
References: <69074@nixpkgs.nixlore.dev> <69074.rc326039231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69074#discussion_r326429364
X-GitHub-Login: craigem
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

Hi @alexarice, thanks for the reviews.

I am happy to be maintainer but ofBorg failed when I put my name in it, so a second commit removed my name so I could see the tests pass.
