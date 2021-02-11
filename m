From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Thu, 11 Feb 2021 08:46:02 +0000
Message-ID: <83433.c777283388@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-777283388
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised by this aswell but I'm not seeing any legal expertise in that article. Having read the SSPL's (rather small) modification to the AGPL, the article reads like your typical intentionally misleading/borderline factually wrong political garbage honestly.  

No service provider is restricted by the SSPL. They can offer the service as much as they want with any modifications they like as long as they make the source available to their users.  
Claiming this violates the OSD6 is the same as claiming that not being able to distribute a GPL'd binary without offering the source violates it in my eyes.

The purpose of the SSPL actually is not to place these "restrictions" but to make the freedoms already given to MongoDB licensees by the AGPL clearer so that MongoDB doesn't have to sue the violators.    
The AGPL already places the same kind of "restriction" (a stronger one actually); if the SSPL is considered "proprietary", the AGPL would have to be too ...but it's OSI-approved?

The only actual potential violation of their Open Source definition is the requirement would be OSD9 as the SSPL requires a lot of other software to be source-available which even I think is overstepping it but the article doesn't even even mention that. A legal expert should've picked up on that immediately.

This is saddening because I thought the OSI was trustable and fighting for a good cause but this makes me consider otherwise and, given that, I don't think we should base our definition of FOSS on theirs.

To be clear, I don't think the SSPL is a great license (especially because of the potential OSD9 violation) but it's certainly not unfree or anywhere close to proprietary.

Edit: I found some [more differentiated discussion on this](https://opensource.org/LicenseReview122018) but all official rejection of the SSPL as a Free or OS license I have found seems to be political, not factual.
