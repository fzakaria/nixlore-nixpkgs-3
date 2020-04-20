From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrogen-unstable: init at 1.0.0-beta2
Date: Mon, 20 Apr 2020 10:21:41 +0000
Message-ID: <85454.c616454544@nixpkgs.nixlore.dev>
In-Reply-To: <85454@nixpkgs.nixlore.dev>
References: <85454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85454#issuecomment-616454544
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release does not contain GMkit (the old default drum kit), so it can't play old projects that use it until you install GMkit yourself. (There does not seem to be an automatic migration to the new default GMRockKit.) GMkit can be extracted from the [old archive](https://github.com/hydrogen-music/hydrogen/archive/720aee57c972f8592e2ab400ba0b8c36fd131ea4.zip) and saved in `~/.hydrogen/data/drumkits/GMkit`
