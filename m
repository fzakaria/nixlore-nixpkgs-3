From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: patch CVE-2016-0728 [security, local privilege escalation]
Date: Wed, 20 Jan 2016 19:12:05 +0000
Message-ID: <12492.c173328158@nixpkgs.nixlore.dev>
In-Reply-To: <12492@nixpkgs.nixlore.dev>
References: <12492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12492#issuecomment-173328158
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` is there to determinize generated patches. Otherwise `fetchurl` is probably better, even for patches. But this one should be there for a few weeks at most.
