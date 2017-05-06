From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matplotlib is missing GSettings
Date: Sat, 06 May 2017 10:45:20 +0000
Message-ID: <25351.c299631375@nixpkgs.nixlore.dev>
In-Reply-To: <25351@nixpkgs.nixlore.dev>
References: <25351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25351#issuecomment-299631375
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading https://github.com/NixOS/nixpkgs/issues/24880 I tried adding to the buildInputs `wrapGAppsHook` and `gsettings_desktop_schemas` but it didn't help. Anyone knows how to fix it?
