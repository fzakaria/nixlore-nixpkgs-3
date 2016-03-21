From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox can't start due to missing libGL.so.1
Date: Mon, 21 Mar 2016 13:15:28 +0000
Message-ID: <13859.c199269110@nixpkgs.nixlore.dev>
In-Reply-To: <13859@nixpkgs.nixlore.dev>
References: <13859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13859#issuecomment-199269110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think that patch isn't a good approach. IIRC it won't work if the machine is using some different kernel driver, e.g. a proprietary one. See #9415 for libGL on non-NixOS.
