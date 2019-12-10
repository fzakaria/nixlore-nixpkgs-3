From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Tue, 10 Dec 2019 17:08:39 +0000
Message-ID: <71300.c564133983@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-564133983
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
alacritty|alacritty terminal emulator,
	rs1=\Ec\E]104\007, use=xterm+256color,
	use=alacritty+common,
```

The 3 lines of terminfo.src are indeed a lot different than this:

https://github.com/jwilm/alacritty/blob/36185c47533d6189c9116df7a41a13766ca2b40c/extra/alacritty.info#L1-L13

And that's ignoring `alacritty+common`
