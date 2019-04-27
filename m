From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] wpa_supplicant: fix SAE and EAP_PWD vulnerabilities
Date: Sat, 27 Apr 2019 15:05:22 +0000
Message-ID: <60143.c487293390@nixpkgs.nixlore.dev>
In-Reply-To: <60143@nixpkgs.nixlore.dev>
References: <60143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60143#issuecomment-487293390
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really think it's a good idea to bump `wpa_supplicant` in a stable branch?
In many other places this usually isn't done.

I felt doing just security fixes for this would be appropriate. Thoughts @NixOS/backports ?
