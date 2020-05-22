From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: python-2.7.18: 4 advisories
Date: Fri, 22 May 2020 06:27:03 +0000
Message-ID: <88384.c632512425@nixpkgs.nixlore.dev>
In-Reply-To: <88384@nixpkgs.nixlore.dev>
References: <88384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88384#issuecomment-632512425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I agree with marking it as insecure unless/until someone steps up and promises to do this work.

EDIT: but we'll need to check how many packages gets killed by that step &ndash; most may be just from "safe" build-time-only dependencies (possibly transitive ones).  And 20.03 release may be a problem.
