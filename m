From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: dumping very large path (> 256 MiB); this may run out of memory
Date: Fri, 08 Jan 2016 17:43:24 +0000
Message-ID: <12243.c170070565@nixpkgs.nixlore.dev>
In-Reply-To: <12243@nixpkgs.nixlore.dev>
References: <12243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12243#issuecomment-170070565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _is_ an enhancement/bug with low priority. The warning is there so that you're not confused by silently running out of RAM.
