From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 18:14:11 +0000
Message-ID: <7013.c87037972@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-87037972
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick note that I prefer the following:
> 
> ```
> ++ optional stdenv.cc.cc.isClang [ "--cc=clang" ];
> ```

@codyopel, update: this won't work on other platforms in this form.  

See https://github.com/NixOS/nixpkgs/pull/7023#issuecomment-87017534 for correct usage.
