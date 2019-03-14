From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma: handle kbuildsycoca5 better
Date: Thu, 14 Mar 2019 17:14:46 +0000
Message-ID: <57037.c472970596@nixpkgs.nixlore.dev>
In-Reply-To: <57037@nixpkgs.nixlore.dev>
References: <57037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57037#issuecomment-472970596
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a typo in line 247 of `nixos/modules/services/x11/desktop-managers/plasma5.nix`: a missing hash likely makes the script fail at this line. I didn't test it though.
