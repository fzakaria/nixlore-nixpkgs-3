From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling plymouth hides ZFS password prompt
Date: Tue, 16 Aug 2022 03:43:59 +0000
Message-ID: <44965.c1216107961@nixpkgs.nixlore.dev>
In-Reply-To: <44965@nixpkgs.nixlore.dev>
References: <44965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44965#issuecomment-1216107961
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That note as it's currently written is *a little* outdated. It's definitely still experimental, but I wouldn't say *highly* experimental anymore. Quite a few of us actually daily drive it with a variety of fancy initrd use cases. And at this point we do actually support most of what the old scripted initrd supports; we're pretty much just missing networking (#169116 is near completion for that), and some of the fancier LUKS options.
