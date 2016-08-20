From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: 3.20.8 -> 3.20.9
Date: Sat, 20 Aug 2016 15:16:04 +0000
Message-ID: <17852.c241205643@nixpkgs.nixlore.dev>
In-Reply-To: <17852@nixpkgs.nixlore.dev>
References: <17852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17852#issuecomment-241205643
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've pushed some updates to vala & libsecret (https://github.com/NixOS/nixpkgs/pull/17865 & https://github.com/NixOS/nixpkgs/pull/17867) that are relevant.

More importantly, I've raised an issue here https://github.com/NixOS/nixpkgs/pull/17865 that asks for vala to track the current release to match the current glib & gtk. The problem is that vala tends to update bindings and symbols for many of the gnome \ gtk packages so there's some runtime & compile errors when there's a version mismatch.

Anyhow, I think when all these changes merge, the gnome \ gtk stuff should be up-do-date and ready for stable release :)
