From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl list-unit-files" doesn't work
Date: Tue, 16 Feb 2016 18:14:08 +0000
Message-ID: <1083.c184806892@nixpkgs.nixlore.dev>
In-Reply-To: <1083@nixpkgs.nixlore.dev>
References: <1083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1083#issuecomment-184806892
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar yeah... I feel I don't quite understand the design of both systemd and nixos well enough yet, but I will try to spend some time researching it. For instance poettering says explicitly "we'd never read install information through symlinks" in that commit I linked to above which seems to rule this out? At yet symlinks under /usr are ok? Also... I don't know how `config_path` (which is what I'm removing the NOFOLLOW from) fits into this logic.
