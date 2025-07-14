From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request intel oneapi
Date: Mon, 14 Jul 2025 16:00:14 +0000
Message-ID: <74148.c3070119423@nixpkgs.nixlore.dev>
In-Reply-To: <74148@nixpkgs.nixlore.dev>
References: <74148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74148#issuecomment-3070119423
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blenderfreaky wow, thank you for impressive trials and solution(hence PR)! 

When I first skimmed the PR, the first thought that came to my mind is:

> Are these intel engineers joking with us? What a massive complexity is this?!

To me it seems like we need to closely collaborate with Intel engineers and get these packages to lean and clean state, and then keep our contributions, PRs to `nixpkgs` granular so they can be reviewed and merged easily.

I've done a similar `buildFHSEnv` hack, that was necessary to get the manually installed `icx` compiler(Through the manual download of the OpenVINO Base Kit 2025.2)  working. To me it seems thats the core, beginning phase to everything else, so we can start by that package first. What do you think @blenderfreaky ?

I've always thought everything starts with the `intel/llvm` software/compilers @blenderfreaky . So far, I've struggled to get that to compile but my trials continue and your awesome(yet complex) solution on the PR #424900 might be helpful. Here is my current log/ exchange with Intel: https://github.com/intel/llvm/issues/19347
