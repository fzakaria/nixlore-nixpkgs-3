From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.4 -> 0.9.5
Date: Tue, 21 Mar 2017 16:46:05 +0000
Message-ID: <24131.rc107209113@nixpkgs.nixlore.dev>
In-Reply-To: <24131.patch.4ac06ea6a13b@nixpkgs.nixlore.dev>
References: <24131@nixpkgs.nixlore.dev> <24131.patch.4ac06ea6a13b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24131#discussion_r107209113
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -92,10 +92,7 @@ in {
>        workers = mkOption {
>          type = types.listOf types.str;
>          description = "List of Workers.";
> -        default = [
> -          "worker.Worker('example-worker', 'pass')"
> -        ];
> -        example = [ "worker.LocalWorker('example-worker')" ];

why did you drop the example here?
