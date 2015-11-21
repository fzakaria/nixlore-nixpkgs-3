From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 16:04:30 +0000
Message-ID: <11177.c158658908@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158658908
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Second question: you can code an arbitrary fetcher &ndash; we have fetchgit, fetchzip, fetchsvn, ... it's an arbitrary builder that is given access to network because the hash of output is specified in advance.
