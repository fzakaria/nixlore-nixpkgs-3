From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Thu, 26 Apr 2018 17:17:21 +0000
Message-ID: <39476.c384720047@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384720047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the `-j` parameter was intentionally halved for chromium, because it was frequently exhausting memory of the builders.  Some other such tuning could be done, but I feel half-blind in this.
