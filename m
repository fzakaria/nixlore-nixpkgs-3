From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.87-153 -> 4.14.94-155
Date: Fri, 15 Feb 2019 18:53:22 +0000
Message-ID: <55845.c464159122@nixpkgs.nixlore.dev>
In-Reply-To: <55845@nixpkgs.nixlore.dev>
References: <55845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55845#issuecomment-464159122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was being backported to all branches.  You try to apply the patch and either it succeeds or it tells you it can't (and notices that reverse application would work).
