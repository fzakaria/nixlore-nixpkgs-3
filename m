From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: building timed out after 36000 seconds
Date: Mon, 01 Oct 2018 16:44:15 +0000
Message-ID: <47394.c425977970@nixpkgs.nixlore.dev>
In-Reply-To: <47394@nixpkgs.nixlore.dev>
References: <47394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47394#issuecomment-425977970
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this seems to happen sometimes...
Would someone with Hydra access rights please restart the chromium build https://hydra.nixos.org/build/81920892 .

The chromium test probably needs to be restarted as well (but not before the chromium build succeeds, or we'll build it twice in parallel): https://hydra.nixos.org/build/82179994

cc @vcunat
