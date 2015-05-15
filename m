From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freerdpUnstable build error
Date: Fri, 15 May 2015 20:15:59 +0000
Message-ID: <7841.c102515614@nixpkgs.nixlore.dev>
In-Reply-To: <7841@nixpkgs.nixlore.dev>
References: <7841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7841#issuecomment-102515614
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe the range returned by Hydra was wrong. I suspect cmake update is the cause, merged into master on 07338d13c97df.
