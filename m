From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: patch-2.7.6: 1 advisory
Date: Sat, 30 May 2020 22:07:46 +0000
Message-ID: <88377.c636391286@nixpkgs.nixlore.dev>
In-Reply-To: <88377@nixpkgs.nixlore.dev>
References: <88377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88377#issuecomment-636391286
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue description is
> GNU patch through 2.7.6 contains a free(p_line[p_end]) Double Free vulnerability in the function another_hunk in pch.c that can cause a denial of service via a crafted patch file.

I guess this isn't bad enough to mark the package as vulnerable by `meta.knownVulnerabilities`. Especially since this would essentially break everything... What do you think?
