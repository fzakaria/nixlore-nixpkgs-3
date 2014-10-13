From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: Update to latest release 2014.20140927
Date: Mon, 13 Oct 2014 21:22:45 +0000
Message-ID: <4507.c58956839@nixpkgs.nixlore.dev>
In-Reply-To: <4507@nixpkgs.nixlore.dev>
References: <4507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4507#issuecomment-58956839
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failed without `gmp`:

```
[...]
checking for icu-config... icu-config
checking requested system `zlib' library... ok
checking requested system `libpaper' library... ok
checking requested system `freetype2' library... ok
checking requested system `potrace' library... ok
checking requested system `pixman' library... ok
checking requested system `gmp' library... failed
checking requested system `mpfr' library... failed
checking requested system `poppler' library... failed
checking requested system `xpdf' library... failed
checking requested system `zziplib' library... failed
checking requested system `graphite2' library... failed
checking requested system `icu' library... failed
checking requested system `harfbuzz' library... failed
configure: error: some requested system libraries failed
+ echo 1
done (exit status 1) Mon Oct 13 21:18:13 UTC 2014
builder for `/nix/store/87wmd2bkss8s3b8hqhyrlxrjys1ndm4n-texlive-core-2014.drv' failed with exit code 1
error: build of `/nix/store/87wmd2bkss8s3b8hqhyrlxrjys1ndm4n-texlive-core-2014.drv' failed
```

any idea?
