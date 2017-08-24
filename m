From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: global: GTAGSCONF path
Date: Thu, 24 Aug 2017 02:57:29 +0000
Message-ID: <26971.c324519021@nixpkgs.nixlore.dev>
In-Reply-To: <26971@nixpkgs.nixlore.dev>
References: <26971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26971#issuecomment-324519021
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB

I am facing the same issue as well and have reverted https://github.com/NixOS/nixpkgs/pull/24057 to fix the issue. I believe the issue in the original PR can be fixed by copying gtags.conf from the installation directory in to the users home folder as ~/.globalrc. Is that an acceptable solution? If yes, can we revert https://github.com/NixOS/nixpkgs/commit/5f488bfc342371d632fe95a3d1c11cc91f03c442

CC: @lpenz @acowley
