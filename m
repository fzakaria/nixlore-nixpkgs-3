From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-unfree: Cannot build with kernel 4.{2, 3}
Date: Fri, 18 Sep 2015 16:27:26 +0000
Message-ID: <9903.c141498995@nixpkgs.nixlore.dev>
In-Reply-To: <9903@nixpkgs.nixlore.dev>
References: <9903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9903#issuecomment-141498995
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `amdgpu` is in 4.3, but currently supported only by the open-source userland (Mesa). Soon or later, though, AMD is planning to abandon its proprietary `fglrx` kernel module entirely, and to release a proprietary userland based on `amdgpu`. IOW, there isn't going to be a proprietary kernel module at all for much longer.
