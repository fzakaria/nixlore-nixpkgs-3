From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unexpected EOF reading a line
Date: Sun, 12 Nov 2017 12:11:46 +0000
Message-ID: <29257.c343732745@nixpkgs.nixlore.dev>
In-Reply-To: <29257@nixpkgs.nixlore.dev>
References: <29257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29257#issuecomment-343732745
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with nix 1.12pre5663_c7af84ce which I have installed on the NixOS system profile.

Another way to get around the issue is to execute `nix-shell -p nix` which should give an older version of nix that works with user profiles.
