From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade causes high cpu and memory load
Date: Tue, 21 Jan 2020 14:15:31 +0000
Message-ID: <77971.c576700612@nixpkgs.nixlore.dev>
In-Reply-To: <77971@nixpkgs.nixlore.dev>
References: <77971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77971#issuecomment-576700612
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already have
```
nix={

    daemonIONiceLevel=7;
    daemonNiceLevel=19;
};
```
however if the rebuild include some big package,the system still degrades in quality and even makes polkit timeout before any prompt appears ,so I don't think that nice levels are sufficient
