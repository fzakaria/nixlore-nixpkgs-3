From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: skypeforlinux hash mismatch
Date: Fri, 12 May 2017 08:06:15 +0000
Message-ID: <25729.c301011869@nixpkgs.nixlore.dev>
In-Reply-To: <25729@nixpkgs.nixlore.dev>
References: <25729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25729#issuecomment-301011869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh snap. It is not a stable url:

```
      fetchurl {                                                                                                                                                             
        url = "https://repo.skype.com/latest/skypeforlinux-64.deb";                                                                                                          
        sha256 = "18v861x0n2q2jaglap8193sia476dwkwr0ccfzl29mi5ijma24ml";                                                                                                     
      }
```

We need a more stable mirror here. Otherwise it will always break.
