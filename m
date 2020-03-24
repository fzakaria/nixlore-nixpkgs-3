From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Tue, 24 Mar 2020 17:05:21 +0000
Message-ID: <82082.c603373823@nixpkgs.nixlore.dev>
In-Reply-To: <82082@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#issuecomment-603373823
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great that this is finally being packaged!
I've built an tested several cuda/opencl * tcmalloc combos successfully (builds and runs fine).

I think just defaulting to tcmalloc would be better if we even make it configurable.

Also, the buildbot probably won't evaluate anything with cuda because of it's unfree nature.

Other than the above, LGTM, the quicker we merge the better!
