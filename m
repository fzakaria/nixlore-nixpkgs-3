From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.extraConfig: "Match" configuration may be prepended, sshd fails
Date: Thu, 28 Dec 2017 23:33:07 +0000
Message-ID: <12265.c354374422@nixpkgs.nixlore.dev>
In-Reply-To: <12265@nixpkgs.nixlore.dev>
References: <12265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12265#issuecomment-354374422
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed by d9d6a92 . #13393 was a dupe of this issue.
