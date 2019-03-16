From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove libfreetype.so from adoptopenjdk's derivation.
Date: Sat, 16 Mar 2019 13:41:44 +0000
Message-ID: <57750.c473531161@nixpkgs.nixlore.dev>
In-Reply-To: <57750@nixpkgs.nixlore.dev>
References: <57750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57750#issuecomment-473531161
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think (ii) is a better solution because it means we aren't overriding adoptopenjdk's dependencies.

Looks like (ii) could be done via https://nixos.org/nixpkgs/manual/#chap-multiple-output .
