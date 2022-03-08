From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: autosub
Date: Tue, 08 Mar 2022 00:36:51 +0000
Message-ID: <80549.c1061285394@nixpkgs.nixlore.dev>
In-Reply-To: <80549@nixpkgs.nixlore.dev>
References: <80549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80549#issuecomment-1061285394
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have packaged [autosub by abhirooptalasila](https://github.com/abhirooptalasila/AutoSub) in [my nur-packages](https://github.com/milahu/nur-packages/tree/master/pkgs/autosub-by-abhirooptalasila/default.nix)
but its a different autosub, using DeepSpeech or Coqui-STT
quality of DeepSpeech is impressive for offline spech recognition, STT not so much

`BingLingGroup/autosub` should be easier to package,
cos its using only online speech recognition, so no tensorflow etc

another "autosub" tool with online speech recognition is my [srtgen](https://github.com/milahu/srtgen) packaged in [srtgen/default.nix](https://github.com/milahu/nur-packages/blob/master/pkgs/srtgen/default.nix)
which currently supports only google cloud speech (cost is about 1 usd per hour)
