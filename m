From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lookup hunspell dictionaries in XDG_DATA_DIRS
Date: Sat, 03 Aug 2019 06:10:17 +0000
Message-ID: <65349.c517898369@nixpkgs.nixlore.dev>
In-Reply-To: <65349@nixpkgs.nixlore.dev>
References: <65349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65349#issuecomment-517898369
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this done with other dictionaries, such as aspell? Also, what if I do not want such impurity? I suppose it could be wrapped with `set XDG_DATA_DIRS=`. See e.g. https://github.com/NixOS/nixpkgs/pull/26622 for `aspell`.
