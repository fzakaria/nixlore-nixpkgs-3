From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sun, 17 Mar 2019 15:42:45 +0000
Message-ID: <57770.c473677687@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473677687
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`radv`, the vulkan impl that ships with `mesa` might be the culprit.

AMD also has their own vulkan implementation called `amdvlk`  for linux which is open source and might be more  stable as AMD maintains it themselves
https://www.phoronix.com/scan.php?page=article&item=amdvlk-radv-okt18&num=1

perhaps switching to that fixes the issues?  im not sure how to do so though.  would have to research that a bit
