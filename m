From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Newer version of pango seems to have broken a few packages
Date: Sat, 21 Dec 2019 18:05:03 +0000
Message-ID: <75790.c568200221@nixpkgs.nixlore.dev>
In-Reply-To: <75790@nixpkgs.nixlore.dev>
References: <75790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75790#issuecomment-568200221
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it breaks anydesk thus either we mark anydesk as broken or we fix that?

Anydesk shouldn't use this deprecated library. Yes, we can mark it as broken.
