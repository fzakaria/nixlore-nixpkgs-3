From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 4.4.0.r1 -> 5.6.1
Date: Fri, 28 Feb 2020 07:00:28 +0000
Message-ID: <81207.c592368049@nixpkgs.nixlore.dev>
In-Reply-To: <81207@nixpkgs.nixlore.dev>
References: <81207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81207#issuecomment-592368049
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems we have a file in the incorrect directory again
```
├── lib
│   └── python3.6
│       └── site-packages
│           ├── nix
│           │   └── store
│           │       └── fxpc54y7r5jdjgrgb98inybkn22fm0vz-python3-3.6.10
│           │           └── share
│           │               └── applications
│           │                   └── extras-ulauncher.desktop
```
