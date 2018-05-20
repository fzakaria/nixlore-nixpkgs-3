From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: wrap with cc-wrapper to provide location of headers
Date: Sun, 20 May 2018 01:29:28 +0000
Message-ID: <40746.c390450993@nixpkgs.nixlore.dev>
In-Reply-To: <40746@nixpkgs.nixlore.dev>
References: <40746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40746#issuecomment-390450993
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no familiarity with the nix cross infrastructure, though it seems like it's been getting a lot of work lately. Maybe have a look at the commit logs for cc-wrapper to find someone to ask?

I think it would be great if rust-bindgen Just Worked when the target machine differs from the host, but support for the common (non-cross) case would be a good start. I have no idea if the rust infrastructure (old or new) handles crosscompilation at all yet; @P-E-Meunier might know more about that.
