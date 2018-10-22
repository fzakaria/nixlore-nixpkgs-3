From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace overridePythonAttrs with overrideArgs, add for Rust and Go as well
Date: Mon, 22 Oct 2018 07:03:05 +0000
Message-ID: <46842.c431755441@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842#issuecomment-431755441
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am against renaming the functions in this PR. `overridePythonAttrs` is used a lot outside of Nixpkgs already and I don't want to do any such ad-hoc standardization without going through an RFC where we identify and decide on parts to standardize.
