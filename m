From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DisplayLink driver and module
Date: Mon, 12 Sep 2016 20:35:06 +0000
Message-ID: <18041.c246483052@nixpkgs.nixlore.dev>
In-Reply-To: <18041@nixpkgs.nixlore.dev>
References: <18041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18041#issuecomment-246483052
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! I just ran `xrandr --setprovideroutputsource 1 0` and now it's working! :smile: 

Unfortunately I don't know exactly what the difference is between now and the last time I tried this. Possibilities are:
- I'm currently using a different display and a different HDMI cable
- This time I built the PR directly, whereas previously I was cherry-picking onto NixOS 16.03
