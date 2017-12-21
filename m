From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update sssd integration with pam as documented by RedHat
Date: Thu, 21 Dec 2017 11:03:37 +0000
Message-ID: <31969.c353323462@nixpkgs.nixlore.dev>
In-Reply-To: <31969@nixpkgs.nixlore.dev>
References: <31969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31969#issuecomment-353323462
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc btw when looking at the PR again, this doesn't seem to change anything in the pam config unless the new option is set to true (which is false by default). So I guess it should be fine to merge ?
