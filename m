From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Thu, 30 Jan 2020 15:12:08 +0000
Message-ID: <76821.rc373006857@nixpkgs.nixlore.dev>
In-Reply-To: <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r373006857
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -91,6 +91,7 @@ in
>    flannel = handleTestOn ["x86_64-linux"] ./flannel.nix {};
>    fluentd = handleTest ./fluentd.nix {};
>    fontconfig-default-fonts = handleTest ./fontconfig-default-fonts.nix {};
> +  freeswitch = handleTest freeswitch.nix {};

Oh, mistake here, should be `./freeswitch.nix`, that's why ofborg couldn't run the test.
