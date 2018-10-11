From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 4.14 breakage tracking issue
Date: Thu, 11 Oct 2018 09:02:28 +0000
Message-ID: <31640.c428878122@nixpkgs.nixlore.dev>
In-Reply-To: <31640@nixpkgs.nixlore.dev>
References: <31640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31640#issuecomment-428878122
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amdgpu-pro bump was merged.  It doesn't build _now_ with 4.14, but that's probably just a minor libelf issue.  On the whole it seems like it has few users if any.
