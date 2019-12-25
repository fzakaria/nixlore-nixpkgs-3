From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplenote: 1.11.0 -> 1.12.0
Date: Wed, 25 Dec 2019 19:30:44 +0000
Message-ID: <76421.c568925044@nixpkgs.nixlore.dev>
In-Reply-To: <76421@nixpkgs.nixlore.dev>
References: <76421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76421#issuecomment-568925044
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, the 
```
runtimeDependencies = [
   udev.lib
];
```

makes it so that error doesn't pop up.
Though perhaps it's something that you can't put in `rpath` to fix.
