From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Sat, 11 Aug 2018 04:06:28 +0000
Message-ID: <30742.c412249100@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-412249100
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I have run into this issue trying to build a package for "spotifyd".
I get duplicate versions of 'rust-crypto', which is the only [replace] directive in the project.

Did you ever find a solution?
