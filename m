From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Wed, 04 Dec 2019 11:26:32 +0000
Message-ID: <68809.c561603274@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-561603274
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks guys! This worked for me. In addition to this I had to **remove** `services.compton.backend = "glx"`(or set it to `services.compton.backend = "xrender" which is also default). Now the the systems seems stable to me :tada:
