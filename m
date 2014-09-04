From: "christopherpoole" <christopherpoole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add the Geant4 Monte Carlo radiation transport toolkit and its Python bindings.
Date: Thu, 04 Sep 2014 22:24:10 +0000
Message-ID: <3963.c54554189@nixpkgs.nixlore.dev>
In-Reply-To: <3963@nixpkgs.nixlore.dev>
References: <3963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3963#issuecomment-54554189
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When publishing research, authors will make reference to the specific
patched version they used for their simulations. For validation of results
it is important to work with the correct patch version, and subsequently
examine improvements brought about by the latest version. The changes added
to patches are not always trivial when considering the simulation output.
They may make no difference to the software from a development point of
view however.

I will also note that Geant4 has a fixed and regular versioning and release
cycle that is broadly independent of changes made.
On 05/09/2014 3:08 am, "Michael Raskin" notifications@github.com wrote:

> Is there a reason to package multiple patchlevels of the previous major
> version (with the same minor version) from the get-go?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3963#issuecomment-54511270.
