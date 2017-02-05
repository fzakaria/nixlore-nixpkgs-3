From: "kReoSo" <kReoSo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabled samba, but no smbpasswd/pdbedit exists
Date: Sun, 05 Feb 2017 03:45:04 +0000
Message-ID: <22435.c277495473@nixpkgs.nixlore.dev>
In-Reply-To: <22435@nixpkgs.nixlore.dev>
References: <22435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22435#issuecomment-277495473
X-GitHub-Login: kReoSo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the samba package is actually installed in the directory `/nix/store/.......-samba-4.5.3`, and there are all the binaries I sought. It's just not in my PATH variable.(perhaps related to that I enabled and used zsh?)

I don't know it is intended, but if so, it should be noted in the manual or wiki IMHO. 

Problem solved for me, so I'm closing this issue.
