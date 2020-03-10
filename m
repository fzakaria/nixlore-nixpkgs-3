From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: Enable parallel building
Date: Tue, 10 Mar 2020 16:57:17 +0000
Message-ID: <82260.c597197259@nixpkgs.nixlore.dev>
In-Reply-To: <82260@nixpkgs.nixlore.dev>
References: <82260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82260#issuecomment-597197259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I do not have it in my cleanup branch. Must have accidentally removed. Though the main slowness comes from the GraphBLAS package build and my branch introduces a separate GraphBLAS so that should help too.
