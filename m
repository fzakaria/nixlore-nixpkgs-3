From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CadQuery, CQ-editor and cqparts
Date: Thu, 21 Nov 2019 17:38:23 +0000
Message-ID: <65830.c557194060@nixpkgs.nixlore.dev>
In-Reply-To: <65830@nixpkgs.nixlore.dev>
References: <65830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65830#issuecomment-557194060
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my configuration.nix

          marcus7070 = import (fetchFromGitHub {
            owner = "marcus7070";
            repo = "nixpkgs";
            rev = "07abf0a8723cae353e65a89259462966fe681c98";
            sha256 =
"143bl8n4fcz21dwkc5jq3j8jf7jcf683901ni11nvr34hffsv47i";
          }) {  config.allowUnfree = true;  };

marcus7070.cq-editor

====================================++ cadquery building now.. (opencascade)

I didn't see detail the code  because I'm tired at yesterday so late subway.
I'm trying now (building...)
I wish success...
I'm korean 3d BEMS related programmer. so next ifcopenshell g,.g  Thanks.

2019년 11월 20일 (수) 오후 12:04, Marcus Boyd <notifications@github.com>님이 작성:

> hmm;;; help me~*
>
> Hi @PlumpMath <https://github.com/PlumpMath>, were you using all the code
> from this branch? #66254 <https://github.com/NixOS/nixpkgs/pull/66254>
>
> PythonOCC comes from the let statement in
> pkgs/development/python-modules/cadquery/default.nix
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/65830?email_source=notifications&email_token=AAJJOPPALR5GZUHDJTCUWADQUSSLTA5CNFSM4IJCINQKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEEQRE4I#issuecomment-555815537>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAJJOPIV5O3SNWRBKCM5P5TQUSSLTANCNFSM4IJCINQA>
> .
>
