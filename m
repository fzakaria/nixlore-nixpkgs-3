From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glibc compilation more pure.
Date: Sun, 06 Apr 2014 15:15:02 +0000
Message-ID: <2131.c39670900@nixpkgs.nixlore.dev>
In-Reply-To: <2131@nixpkgs.nixlore.dev>
References: <2131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39670900
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, really, the archives produced by the current glibc job are **non**-deterministic. Is it that the build system is so silly that it passes `U` flag to ar? I'm tempted to patch ar to disregard it :-)
