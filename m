From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gnome and Pantheon: install nixos wallpapers
Date: Wed, 29 Apr 2020 04:40:29 +0000
Message-ID: <86163.c620984854@nixpkgs.nixlore.dev>
In-Reply-To: <86163@nixpkgs.nixlore.dev>
References: <86163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86163#issuecomment-620984854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `mkOption` actually supports `defaultText` so we can have something like a cake and eat it too. The downside is that it is rendered like a string, not a literal:

![image](https://user-images.githubusercontent.com/705123/80561288-4025f680-89e4-11ea-9527-643a18cc9ba3.png)
