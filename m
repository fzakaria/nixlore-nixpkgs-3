From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.10 -> 4.7.12
Date: Sun, 24 Feb 2019 07:51:05 +0000
Message-ID: <55890.c466742964@nixpkgs.nixlore.dev>
In-Reply-To: <55890@nixpkgs.nixlore.dev>
References: <55890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55890#issuecomment-466742964
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the plan is to have `sambaFull` contain the "insecure" combination and hope for admin not to utilize it or something.  Well, `sambaFull` isn't used by default anywhere, so I expect that will be OK, though I can't say I understand stuff around running a samba service.
