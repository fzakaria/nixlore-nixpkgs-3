From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] vvvvvv: init at 2.3-git-2a514b2
Date: Fri, 24 Jan 2020 19:21:52 +0000
Message-ID: <78319.c578265138@nixpkgs.nixlore.dev>
In-Reply-To: <78319@nixpkgs.nixlore.dev>
References: <78319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78319#issuecomment-578265138
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Giving Make and Play a different license from the full version is pretty clearly incorrect. Maybe the binaries should be in a derivation with a new license, and the wrappers for both should be unfree? We could probably get an exception for the Make and Play data.zip by asking the developer.~~

Oh, this was already covered in a review comment...
