From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: Settings schema [..] is not installed
Date: Wed, 12 Aug 2015 03:13:44 +0000
Message-ID: <9208.c130144696@nixpkgs.nixlore.dev>
In-Reply-To: <9208@nixpkgs.nixlore.dev>
References: <9208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9208#issuecomment-130144696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, don't hardcode this path, as there are better ways. The new easiest one should be `wrapGAppsHook`. I'll have a look at this.
