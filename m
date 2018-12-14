From: "vielmetti" <vielmetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certmgr: Add patch for optional trust of self-signed certificates at remote cfssl apiserver
Date: Fri, 14 Dec 2018 11:59:12 +0000
Message-ID: <45567.c447304338@nixpkgs.nixlore.dev>
In-Reply-To: <45567@nixpkgs.nixlore.dev>
References: <45567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45567#issuecomment-447304338
X-GitHub-Login: vielmetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also drop in a reference to Jetstack's cert manager which would appear to support the self-signed certs, based on https://github.com/jetstack/cert-manager/issues/84 and https://github.com/jetstack/cert-manager/pull/637 -- assuming that the broader requirements could potentially be met by that effort as well.
