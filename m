From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plugin "fancy" in Claws Mail is not working
Date: Wed, 21 Oct 2015 16:05:58 +0000
Message-ID: <10421.c149945683@nixpkgs.nixlore.dev>
In-Reply-To: <10421@nixpkgs.nixlore.dev>
References: <10421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10421#issuecomment-149945683
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@khumba 
1. as you said,  adding `shared_mime_info` to `systemPackages` solved the problem of Fancy not working at all.
2. it works when installed via `nix-env` without `shared_mime_info`
3. derivation from your repo works fine with https ;)
