From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Fri, 02 Aug 2019 03:48:34 +0000
Message-ID: <64985.c517537138@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-517537138
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien hmm i tried the above

```
[thedavidmeister@nixos:~]$ scanimage -L
device `v4l:/dev/video0' is a Noname BisonCam, NB Pro: BisonCam, NB  virtual device

[thedavidmeister@nixos:~]$ 
```

still nothing, i rebooted the machine after the switch

any idea what kind of debug commands i could run to get more info?
