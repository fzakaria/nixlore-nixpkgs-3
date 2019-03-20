From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch users of "gnupg1" to plain "gnupg"
Date: Wed, 20 Mar 2019 20:55:25 +0000
Message-ID: <57982.c475024535@nixpkgs.nixlore.dev>
In-Reply-To: <57982@nixpkgs.nixlore.dev>
References: <57982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57982#issuecomment-475024535
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, ideally gnupg1 would point to what we currently call "gnupg1orig". Not sure what's the best transition strategy there. Should I delete the current gnupg1, wait a bit, and then later on rename gnupg1orig to gnugp1? Or should I do that in a single commit?
