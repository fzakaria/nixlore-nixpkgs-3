From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox developer edition package runs as "firefox"
Date: Mon, 30 Apr 2018 18:21:13 +0000
Message-ID: <30905.c385485010@nixpkgs.nixlore.dev>
In-Reply-To: <30905@nixpkgs.nixlore.dev>
References: <30905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30905#issuecomment-385485010
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I try on a new computer. 

Both below installations use "firefox" executable.
```
nix-env -i firefox-devedition-bin-unwrapped 
nix-env -i firefox-devedition-bin 
```

Than:
`which firefox `
the output is: `/home/m1/.nix-profile/bin/firefox`

This is wrong! It should use something like "firefox-dev"
