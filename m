From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell modules: Make 17.09 forwards compatible
Date: Mon, 05 Feb 2018 04:28:58 +0000
Message-ID: <34557.c362978706@nixpkgs.nixlore.dev>
In-Reply-To: <34557@nixpkgs.nixlore.dev>
References: <34557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34557#issuecomment-362978706
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I think the point here is to make sure that you can use `makePackageSet` (*edit* without explicitly specifying the new parameter) with either `17.09` or a recent `nixpkgs`. Right now it's either-or because of the new parameter.
