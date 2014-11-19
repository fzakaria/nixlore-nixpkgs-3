From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium fontconfig tries to read /etc/fonts/fonts.conf and fails
Date: Wed, 19 Nov 2014 22:24:08 +0000
Message-ID: <5050.c63725665@nixpkgs.nixlore.dev>
In-Reply-To: <5050@nixpkgs.nixlore.dev>
References: <5050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5050#issuecomment-63725665
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I should have picked the compat commit to release as soon as possible, and certainly before switching fontconfig in master. I at least do it now 1901da5bbd. It may take a few days to get to the channel.
