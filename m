From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update cogl to 1.9.6
Date: Thu, 05 Dec 2013 22:02:06 +0000
Message-ID: <1335.c29942985@nixpkgs.nixlore.dev>
In-Reply-To: <1335@nixpkgs.nixlore.dev>
References: <1335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1335#issuecomment-29942985
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any particular reason why 1.9.6? First, odd major numbers are unstable; second, there is 1.16.\* already (e.g. in Arch as well).

Cogl and clutter seem to be best to match on the major numbers -- this builds for me: 7e9b24c.
