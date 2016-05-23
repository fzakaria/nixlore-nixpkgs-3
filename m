From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Mon, 23 May 2016 09:59:22 +0000
Message-ID: <9903.c220937948@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-220937948
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer no problems. You can update to 4.4 because @edwtjo fixed ati_unfree build. You cannot update to 4.6 yet with ati_unfree and I don't think ati_unfree will be supported for any newer kernels (as even Ubuntu drops fglrx support)

When I switch to free drivers, I have much smoother experience than with ati_unfree. But 3D is 10x slower and redshift doesn't make screen red on my APU. It's up for you to decide, but IMO _this_ issue can be closed.

PS. Waiting for amdgpu...
