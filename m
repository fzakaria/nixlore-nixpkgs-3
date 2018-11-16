From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Fri, 16 Nov 2018 23:07:46 +0000
Message-ID: <48926.c439556211@nixpkgs.nixlore.dev>
In-Reply-To: <48926@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#issuecomment-439556211
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I've found a much better and more robust way to do this, and will open up a follow-up PR this weekend with the details.  The implementation in this PR works -- but only if you're in a builder context where you've sourced the information, which means finished/tested packages may be unusable.
