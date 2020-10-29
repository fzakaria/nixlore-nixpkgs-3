From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninja: make reproducible
Date: Thu, 29 Oct 2020 12:32:19 +0000
Message-ID: <55421.c718722521@nixpkgs.nixlore.dev>
In-Reply-To: <55421@nixpkgs.nixlore.dev>
References: <55421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55421#issuecomment-718722521
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 12:29 <qyliss> gchristensen: do you still agree with https://github.com/NixOS/nixpkgs/pull/55421#issuecomment-461623918, considering it's been over a year and 2 of the 20 broken packages on r13y.com are Nix and the Nix manual?
> 12:29 <qyliss> *NixOS manual
> 12:30 <gchristensen> well...yes, because the IDs are really bad. I'd rather a build-time test that looks for bad IDs and fails
> 12:30 <gchristensen> following the principle of https://www.w3.org/Provider/Style/URI
