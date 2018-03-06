From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] janeStreet: 0.9.0 -> 0.10.0 [WIP]
Date: Tue, 06 Mar 2018 14:23:52 +0000
Message-ID: <35439.c370797003@nixpkgs.nixlore.dev>
In-Reply-To: <35439@nixpkgs.nixlore.dev>
References: <35439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35439#issuecomment-370797003
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I tried `core_kernel` and `ppx_jane` and it didn't work, but adding `parsexp` did the trick!

I think just keeping the old janestreet/default.nix works as a temporary workaround while we wait for bap upstream to upgrade to 0.10.0 (https://github.com/BinaryAnalysisPlatform/bap/issues/786). As a bonus, if any other regressions pop up we can also fix them with janestreet/old.nix pretty easily.
