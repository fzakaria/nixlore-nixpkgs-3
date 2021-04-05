From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: speechSynthesis does not work
Date: Mon, 05 Apr 2021 12:52:56 +0000
Message-ID: <41074.c813377592@nixpkgs.nixlore.dev>
In-Reply-To: <41074@nixpkgs.nixlore.dev>
References: <41074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41074#issuecomment-813377592
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with Brave and Firefox :

Steps to reproduce :
1. open browser with speech programs
    ```shell
    nix-shell --packages brave speechd espeak --command "sh -c 'speech-dispatcher --run-single --log-level 5 --timeout 0 & brave --enable-speech-dispatcher https://jsfiddle.net/wdhLd55r/2/'"
    ```
1. click on `Test`

Actual result :
No sound

Expected result :
Speech
