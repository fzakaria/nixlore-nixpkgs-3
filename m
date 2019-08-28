From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Wed, 28 Aug 2019 18:42:33 +0000
Message-ID: <67636.c525872045@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-525872045
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace No it isn't ^
![image](https://user-images.githubusercontent.com/11599075/63883345-4c306300-c9d4-11e9-8c6c-f4483652b569.png)
that's my issue basically, i'd want to be able to access the system configuration from nixpkgs or overlays 
but services.xserver was an example
i'd like to be able to define a scope from configuration.nix and access that scope from a user profile

idk something like being able to define `shared.isMyDesktopPc` or `shared.anything`
and access it from anywhere (nix-env overlays) would also be nice
