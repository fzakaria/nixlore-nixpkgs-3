From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conkeror doesn't work
Date: Sun, 27 Oct 2019 13:39:49 +0000
Message-ID: <48285.c546695627@nixpkgs.nixlore.dev>
In-Reply-To: <48285@nixpkgs.nixlore.dev>
References: <48285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48285#issuecomment-546695627
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@livnev my pull request fixes the `conkeror`. It broke down because the `firefox-esr` package had moved to `firefox-68.1.0esr` but `conkeror` requires `esr-5.2`. 

But according to [conkeror.og](http://conkeror.org/Alternatives) the browser is discontinued and `firefox-esr-5.2' is marked as unsecure so I would rather advocate for removing this package altogether.
