From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for how to create patch files
Date: Fri, 17 Jul 2020 20:20:27 +0000
Message-ID: <31684.c660319823@nixpkgs.nixlore.dev>
In-Reply-To: <31684@nixpkgs.nixlore.dev>
References: <31684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31684#issuecomment-660319823
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firefox codebase is what, mercurial? I would suggest that instead. Or just making a copy before modifying the file and using `diff -u a b`.
