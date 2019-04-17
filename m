From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: make x11 optional, disabled on darwin
Date: Wed, 17 Apr 2019 21:41:11 +0000
Message-ID: <57685.c484272038@nixpkgs.nixlore.dev>
In-Reply-To: <57685@nixpkgs.nixlore.dev>
References: <57685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57685#issuecomment-484272038
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the mess, I rebased accidentally on top of master.
Had to change cairo as well to avoid an indirect dependency on xorg.
