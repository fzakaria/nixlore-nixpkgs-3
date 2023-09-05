From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Tue, 05 Sep 2023 18:12:08 +0000
Message-ID: <26722.c1707084031@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1707084031
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir I disagree with closing this. Systemd initrd is still marked experimental and is not feature complete. The default initrd in NixOS has this issue.
