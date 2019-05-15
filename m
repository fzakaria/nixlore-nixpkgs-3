From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 19:29:35 +0000
Message-ID: <60423.c492792159@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-492792159
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can squash the current progress then. Ideally we want to see that the deduplication doesn't change the hash of the derivation for vscode (the "name to pname" change will need to be split off before we can see that).

Can you clarify this? I agree with " Ideally we want to see that the deduplication doesn't change the hash of the derivation for vscode", but how? ''the "name to pname" change will need to be split off before we can see that'' -> does it change the derivation?
