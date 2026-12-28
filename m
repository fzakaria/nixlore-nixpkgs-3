From: "Malc832" <Malc832@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: open-webui 0.14.1
Date: Mon, 28 Dec 2026 22:24:25 +0000
Message-ID: <607338.c8166264039@nixpkgs.nixlore.dev>
In-Reply-To: <607338@nixpkgs.nixlore.dev>
References: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338#issuecomment-8166264039
X-GitHub-Login: Malc832
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So when I adjust it i get the same error , and  I hope I have done it right

'''
NIXPKGS_ALLOW_UNFREE=1 nix-build ~/Documents/reproducer_nix/reproducer.nix --no-out-link 2>&1 | tee ~/Documents/reproducer_nix/result.txt
'''

https://github.com/user-attachments/assets/22bc459c-ea2b-4c81-a77e-348b917deed0

[result.txt](https://github.com/user-attachments/files/36945693/result.txt)

[reproducer .txt](https://github.com/user-attachments/files/36945709/reproducer.txt)
