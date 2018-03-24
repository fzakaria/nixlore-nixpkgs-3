From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Sat, 24 Mar 2018 19:54:35 +0000
Message-ID: <36880.c375920348@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-375920348
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not had this issue when installing this vagrant plugin in a nix-shell some days ago:

```console
$ nix-shell -p libxml2 libvirt zlib ruby.devEnv pkgconfig
```

I also think this could be a different issue independent from nixpkgs. Neither rubygems nor vagrant have the `ffi` gem installed at the moment. Are you in project with a `Gemfile`?
