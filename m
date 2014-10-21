From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to load driver: nouveau_dri.so
Date: Tue, 21 Oct 2014 08:27:31 +0000
Message-ID: <4606.c59894765@nixpkgs.nixlore.dev>
In-Reply-To: <4606@nixpkgs.nixlore.dev>
References: <4606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4606#issuecomment-59894765
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@valeriangalliat is /usr/lib/x86_64-linux-gnu/libffi.so.5 a symlink to something else?

I think the `libffi.so.5: cannot open shared object file: No such file or directory` error can be misleading. Some times the loader spits that error instead of saying there's something incompatible with binaries/libraries.
