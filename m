From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make glibc compilation more pure.
Date: Sat, 05 Apr 2014 08:45:44 +0000
Message-ID: <2131.c39632596@nixpkgs.nixlore.dev>
In-Reply-To: <2131@nixpkgs.nixlore.dev>
References: <2131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2131#issuecomment-39632596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is still needed? Our binutils does contain ar that creates deterministic archives by default. The only problem might be some of the bootstrapping steps. (Also note that we merged glibc-2.19 to master yesterday.)
