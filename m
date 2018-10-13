From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paprefs does not work
Date: Sat, 13 Oct 2018 15:29:06 +0000
Message-ID: <47947.c429550822@nixpkgs.nixlore.dev>
In-Reply-To: <47947@nixpkgs.nixlore.dev>
References: <47947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47947#issuecomment-429550822
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. I used this as a workaround:
```
programs.dconf.enable = true
environment.systemPackages = [
  gnome3.dconf
  ...
];
