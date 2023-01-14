From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Sat, 14 Jan 2023 16:33:11 +0000
Message-ID: <63489.c1382846343@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-1382846343
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did some grepping and found that there's a defaultFolderExcludeFilters in the baloo source https://github.com/KDE/plasma-desktop/blob/d450e5605f4a5b2bf08054fe316b440400e5b3d7/kcms/baloo/fileexcludefilters.cpp#L68-L94

don't know if it accepts `/nix/store` or just `store`
