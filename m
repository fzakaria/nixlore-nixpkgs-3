From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package tests
Date: Fri, 08 Nov 2019 21:26:47 +0000
Message-ID: <27604.c551995703@nixpkgs.nixlore.dev>
In-Reply-To: <27604@nixpkgs.nixlore.dev>
References: <27604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27604#issuecomment-551995703
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch, @7c6f434c, @timokau what is the status of this effort?

Was the whole idea abandoned after https://github.com/NixOS/nixpkgs/pull/36842 was rejected?

I'm still waiting for a good way to annotate packages with simple tests. Do you agree that checkPhase inside the derivation is currently the best way to do it? Would it be useful if package maintainers add it to their packages? Especially in the context of https://github.com/ryantm/nixpkgs-update/issues/13 and possibly duplicated effort. @ryantm
