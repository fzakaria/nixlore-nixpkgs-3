From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: use go 1.9 instead of 1.10
Date: Fri, 16 Mar 2018 11:31:27 +0000
Message-ID: <37164.c373686817@nixpkgs.nixlore.dev>
In-Reply-To: <37164@nixpkgs.nixlore.dev>
References: <37164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37164#issuecomment-373686817
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Would it be sensible to build the dependent packages as well (_kubectl_, _kubernetes-helm_, _minikube_ afaict)? Also, maybe execute the nixos tests?
