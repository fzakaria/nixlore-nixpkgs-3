From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2019-9848: libreoffice
Date: Fri, 11 Oct 2019 19:04:46 +0000
Message-ID: <65684.c541186991@nixpkgs.nixlore.dev>
In-Reply-To: <65684@nixpkgs.nixlore.dev>
References: <65684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65684#issuecomment-541186991
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the status of this?

`libreoffice-fresh` is at 6.3.0.4 in 19.09 by now, `libreoffice` at 6.2.6.2.

According to https://nvd.nist.gov/vuln/detail/CVE-2019-9848, upgrading to 6.2.5 should be enough, but we might want to bump `libreoffice` to a 6.3.x just to be sure.
