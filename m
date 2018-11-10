From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: fails to launch containers
Date: Sat, 10 Nov 2018 12:23:58 +0000
Message-ID: <25280.c437580298@nixpkgs.nixlore.dev>
In-Reply-To: <25280@nixpkgs.nixlore.dev>
References: <25280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25280#issuecomment-437580298
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 18.09, `lxc profile set default raw.lxc lxc.aa_allow_incomplete=1` no longer seems to be necessary.
