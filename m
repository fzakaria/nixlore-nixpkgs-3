From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: patch for some more CVEs, fix patch urls
Date: Sun, 06 Nov 2016 11:01:35 +0000
Message-ID: <20206.c258673696@nixpkgs.nixlore.dev>
In-Reply-To: <20206@nixpkgs.nixlore.dev>
References: <20206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20206#issuecomment-258673696
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opted for a minimal change atop your version. It isn't very pretty code, but it should go away on next upstream release anyway, and I preferred to avoid re-checking changed hashes and increasing the size of diff. EDIT: no strong opinions on these on my side, to be sure.
