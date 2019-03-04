From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium vaapi support
Date: Mon, 04 Mar 2019 01:02:48 +0000
Message-ID: <21481.c469085937@nixpkgs.nixlore.dev>
In-Reply-To: <21481@nixpkgs.nixlore.dev>
References: <21481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21481#issuecomment-469085937
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there,
I have quite a rudimentary patch at #56794 adding the option to enable vaapi decoding. Would you mind giving it a try so we can make it mergeable?
Use it via override or overlay.
`pkgs.chromium.override {
        VAAPISupport = true;
} 
`
Thanks!
