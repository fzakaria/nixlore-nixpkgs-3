From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.cleanTmpDir=true` removes files in /tmp too late
Date: Fri, 05 Jul 2019 15:01:42 +0000
Message-ID: <4825.c508786599@nixpkgs.nixlore.dev>
In-Reply-To: <4825@nixpkgs.nixlore.dev>
References: <4825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4825#issuecomment-508786599
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, I can finally drop my out of tree patches for this :3 I don't think we should backport this, people may rely on autoLuks on stable.
