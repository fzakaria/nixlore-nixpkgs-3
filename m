From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: reduce closure sizes by not installing tests
Date: Thu, 14 Jan 2016 09:51:05 +0000
Message-ID: <12379.c171590484@nixpkgs.nixlore.dev>
In-Reply-To: <12379@nixpkgs.nixlore.dev>
References: <12379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12379#issuecomment-171590484
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we add another phase after installCheckPhase for this?

There are standard things in stdenv: `postInstallCheck` phase and `postInstallCheckHooks` list.
