From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ed: update to 1.10
Date: Fri, 29 Aug 2014 12:15:23 +0000
Message-ID: <3852.c53867905@nixpkgs.nixlore.dev>
In-Reply-To: <3852@nixpkgs.nixlore.dev>
References: <3852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3852#issuecomment-53867905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the "patch" source is really confusing, as it includes ed only if doCheck is enabled. But it retains a reference to ${ed}/bin/ed in the binary.
