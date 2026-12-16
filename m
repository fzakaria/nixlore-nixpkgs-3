From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: fix CVE-2026-16554, CVE-2026-67215, CVE-2026-67216, CVE-2026-67217
Date: Wed, 16 Dec 2026 23:54:47 +0000
Message-ID: <603416.c7789761064@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416#issuecomment-7789761064
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think i am in the position to judge the overall PR, but i would say fetching from debian is fine (instead of vendoring).
> 
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

I changed the commit with fetchDebianPatch. Initially I preferred not to do it this way since I know that sources revisions might go away when newer package versions are created...
