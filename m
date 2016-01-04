From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A question about kernel module configs and it not being found on Live CD
Date: Mon, 04 Jan 2016 13:07:04 +0000
Message-ID: <10912.c168673050@nixpkgs.nixlore.dev>
In-Reply-To: <10912@nixpkgs.nixlore.dev>
References: <10912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10912#issuecomment-168673050
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for digging up some of the details. The original introduction seems older than @dezgeg's `IKCONFIGS y` and goes to `IKCONFIG_PROC y`, but anyway... let's keep this simple for now, i.e. always built-in.
