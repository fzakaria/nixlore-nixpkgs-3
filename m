From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Replace overridePythonAttrs with overrideArgs, add for Rust and Go as well
Date: Tue, 17 Mar 2020 10:52:49 +0000
Message-ID: <46842.c600005038@nixpkgs.nixlore.dev>
In-Reply-To: <46842@nixpkgs.nixlore.dev>
References: <46842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46842#issuecomment-600005038
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/82772 maps `overrideAttrs` to `overridePythonAttrs`. Maybe this can be done with the other builders as well?
