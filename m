From: "richardtjornhammar" <richardtjornhammar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.RcppArmadillo seems to be broken
Date: Tue, 25 Feb 2020 11:08:13 +0000
Message-ID: <71331.c590813501@nixpkgs.nixlore.dev>
In-Reply-To: <71331@nixpkgs.nixlore.dev>
References: <71331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71331#issuecomment-590813501
X-GitHub-Login: richardtjornhammar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can get this error with below arma.nix shell:

`
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

mkShell {
  buildInputs = [
    rPackages.RcppArmadillo
  ];
}
`
