From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build kernel-4.7.7
Date: Fri, 21 Oct 2016 16:01:02 +0000
Message-ID: <19698.c255416630@nixpkgs.nixlore.dev>
In-Reply-To: <19698@nixpkgs.nixlore.dev>
References: <19698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19698#issuecomment-255416630
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess this either means the grsec module needs to be adapted to the new code somehow, or there's a bug somewhere in the expansion of the `apply` logic (it's unclear to me whether it's the apply itself or the new extension stuff that's tripping up). The error message seems to indicate that the patch is applied twice.
