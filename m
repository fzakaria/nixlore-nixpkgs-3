From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.wireless.networks.<name>.extraConfig
Date: Wed, 11 Oct 2017 22:02:04 +0000
Message-ID: <29622.c335962002@nixpkgs.nixlore.dev>
In-Reply-To: <29622@nixpkgs.nixlore.dev>
References: <29622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29622#issuecomment-335962002
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to add this option but I'm unsure on the implementation.
This really looks like an attribute set but some options are an enumeration (i.e. unquoted) so it can't be simply `types.attrsOf types.str`.
