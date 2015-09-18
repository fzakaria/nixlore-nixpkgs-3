From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs repo is getting unreasonably large
Date: Fri, 18 Sep 2015 05:53:20 +0000
Message-ID: <9907.c141352754@nixpkgs.nixlore.dev>
In-Reply-To: <9907@nixpkgs.nixlore.dev>
References: <9907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9907#issuecomment-141352754
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC one can work reasonably well with a shallow clone nowadays. That seems the best way to approach it in the current situation, if you consider this big...

Other tip I use is sharing `.git` for multiple checkouts on a single machine (I used `git-new-workdir` script). For me this shared `.git` is less than 200 MB and I have all pull requests in there and also some non-official commits. For a nixpkgs dev that doesn't seem much at all, as e.g. a clean work tree takes over 50 MB for me (reported by `du`).
