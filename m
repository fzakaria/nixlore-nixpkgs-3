From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openraPackages.engines.bleed: fix hash
Date: Mon, 20 May 2019 12:57:50 +0000
Message-ID: <61749.c493976228@nixpkgs.nixlore.dev>
In-Reply-To: <61749@nixpkgs.nixlore.dev>
References: <61749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61749#issuecomment-493976228
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, my bad! I initially used the commit that Arch Linux's package for the bleeding release of OpenRA uses and afterwards updated it to the commit just before OpenRA changed the building process. I seemed to only have tested the build and not updated the hash accordingly. Thank you for the fix, that is indeed the hash it should have had!
