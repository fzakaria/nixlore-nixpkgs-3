From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: kconfig-5.54.0: 1 advisory
Date: Wed, 02 Oct 2019 18:19:04 +0000
Message-ID: <70102.c537617606@nixpkgs.nixlore.dev>
In-Reply-To: <70102@nixpkgs.nixlore.dev>
References: <70102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70102#issuecomment-537617606
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@delroth NixOS 19.03 still has `pykde4`, although it is not used. We will need to backport the patch for that, but we can remove `pykde4` from `master`.
