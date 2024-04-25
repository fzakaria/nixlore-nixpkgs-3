From: "grulles" <grulles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't continue boot with missing LUKS disk
Date: Thu, 25 Apr 2024 07:11:14 +0000
Message-ID: <74281.c2076519904@nixpkgs.nixlore.dev>
In-Reply-To: <74281@nixpkgs.nixlore.dev>
References: <74281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74281#issuecomment-2076519904
X-GitHub-Login: grulles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm coming ! 
I read this post and I have pretty the same trouble. 
I had successfully implement LUKS / VG / LV mirror / and two efiboot every thing manage by DISKO
I also add  crypttabExtraOpts = ["nofail"];
If my sys boot with 2 disks : OK no issue
If I remove one disk, the sys can't boot because LUSK device is missing and VG01 can't be mounted. 
Do you know what I missed in my conf ? 
I can provide more details if needed.
Thanks for your help !
