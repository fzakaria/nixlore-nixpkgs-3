From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.pullImage: Skopeo pulls images by digest
Date: Fri, 06 Apr 2018 11:23:26 +0000
Message-ID: <38371.c379224985@nixpkgs.nixlore.dev>
In-Reply-To: <38371@nixpkgs.nixlore.dev>
References: <38371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38371#issuecomment-379224985
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that’s the way to go, yes.
Now all that’s missing is updating the relevant parts of the `dockerTools` manual section as far as I can see.
