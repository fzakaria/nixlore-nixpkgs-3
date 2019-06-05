From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGTRAP in zathura-0.3.3 in print dialog.
Date: Wed, 05 Jun 2019 12:07:03 +0000
Message-ID: <16287.c499055753@nixpkgs.nixlore.dev>
In-Reply-To: <16287@nixpkgs.nixlore.dev>
References: <16287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16287#issuecomment-499055753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches were removed in https://github.com/NixOS/nixpkgs/pull/37932. However, the crash was not actually caused by them but rather by missing GSettings schemas.
