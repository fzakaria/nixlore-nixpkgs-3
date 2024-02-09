From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Fri, 09 Feb 2024 17:28:02 +0000
Message-ID: <26722.c1936313218@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1936313218
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WillPower3309 that doesn't make much sense, because `/run` is a tmpfs anyway and is not persisted on *any* system.
