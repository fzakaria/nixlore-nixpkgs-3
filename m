From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Fri, 03 Aug 2018 12:20:15 +0000
Message-ID: <44029.c410236590@nixpkgs.nixlore.dev>
In-Reply-To: <44029@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#issuecomment-410236590
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil thanks for the suggestions, indeed the code is much better now. I also changed the source definition, copying from what is done in the renoise build, because the dowloaded archive is likely to be personalized and sha256 check would fail. Note that patchelf fails on non-ELF files.
