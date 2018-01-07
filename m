From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: add manpage
Date: Sun, 07 Jan 2018 10:27:07 +0000
Message-ID: <31344.c355812826@nixpkgs.nixlore.dev>
In-Reply-To: <31344@nixpkgs.nixlore.dev>
References: <31344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31344#issuecomment-355812826
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.isBootstrapping`: similar situation doesn't only happen during stdenv bootstrapping.  There are other cases where we have "lighter" versions to reduce the build-time closure or even break cycles (sometimes also run-time closure, but multiple outputs can often handle that one).
