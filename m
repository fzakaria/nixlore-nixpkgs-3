From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo-vm: Disable "pic" hardening
Date: Tue, 04 Apr 2017 10:00:07 +0000
Message-ID: <24595.c291453284@nixpkgs.nixlore.dev>
In-Reply-To: <24595@nixpkgs.nixlore.dev>
References: <24595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24595#issuecomment-291453284
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I would recommend merging this PR in order to fix the current Pharo version and make the test case merged in #24597 pass. This will put everything into a basically okay state: default Pharo VM in NixOS will work but it will still be a bit old.

I am working with Pharo upstream to refresh things more completely. The problem is that not all of the necessary components have official releases at the moment and everybody is running versions served up from the Pharo CI server which is not doing this in a reproducible/nix-friendly way.
