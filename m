From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cetch: init at 071796f
Date: Wed, 16 Oct 2019 23:35:22 +0000
Message-ID: <71265.rc335754795@nixpkgs.nixlore.dev>
In-Reply-To: <71265.patch.016a0d88a98f@nixpkgs.nixlore.dev>
References: <71265@nixpkgs.nixlore.dev> <71265.patch.016a0d88a98f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71265#discussion_r335754795
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6890,6 +6890,11 @@
>      githubId = 1595132;
>      name = "Kranium Gikos Mendoza";
>    };
> +  wooosh = {
> +    email = "crimsonwombat42@gmail.com";
> +    github = "wooosh";
> +    name = "wooosh";

Can you add your `githubId` too please?

You can find it here: https://api.github.com/users/wooosh .

Basically, that's because usernames on GH can change, but ids won't.

See details of why it's useful to NixOS/nixpkgs: https://github.com/NixOS/rfcs/blob/master/rfcs/0039-unprivileged-maintainer-teams.md#changes-to-maintainersmaintainer-listnix .
