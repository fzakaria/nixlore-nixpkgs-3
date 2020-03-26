From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove manual service
Date: Thu, 26 Mar 2020 01:26:32 +0000
Message-ID: <83199.c604175283@nixpkgs.nixlore.dev>
In-Reply-To: <83199@nixpkgs.nixlore.dev>
References: <83199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83199#issuecomment-604175283
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/83199#issuecomment-602484826

This needs to use `mkRemovedOptionModule`, that's actually in the checklist for reviewing contributions in the nixpkgs manual.
