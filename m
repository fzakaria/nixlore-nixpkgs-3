From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install doesn't appear to idempotently set passwords
Date: Fri, 09 Mar 2018 23:25:02 +0000
Message-ID: <36493.c371973978@nixpkgs.nixlore.dev>
In-Reply-To: <36493@nixpkgs.nixlore.dev>
References: <36493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36493#issuecomment-371973978
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has always been false. I never mutable users to true. This problem is about nixos-install not installing a new password even when mutable users is false.
