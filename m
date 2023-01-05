From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd secrets should be per-generation
Date: Thu, 05 Jan 2023 21:11:53 +0000
Message-ID: <85563.c1372769767@nixpkgs.nixlore.dev>
In-Reply-To: <85563@nixpkgs.nixlore.dev>
References: <85563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85563#issuecomment-1372769767
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right; I was hoping the logic could be factored out to be independent of bootloaders to reduce duplication like this and help fix #85000, but fixing it in the individual bootloaders is still better than the status quo. Thanks for looking into this for GRUB.
