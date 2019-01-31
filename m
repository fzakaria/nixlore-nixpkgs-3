From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm7: replace patch with official upstream commit
Date: Thu, 31 Jan 2019 19:30:38 +0000
Message-ID: <54998.c459474927@nixpkgs.nixlore.dev>
In-Reply-To: <54998@nixpkgs.nixlore.dev>
References: <54998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54998#issuecomment-459474927
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a breakage is considered a blocker for merging staging-next to master, it's usually better to first stabilize staging-next before merging in more of other staging changes.  EDIT: _I_ don't really know how severe this particular problem is.
