From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Sat, 01 Jul 2017 18:33:33 +0000
Message-ID: <26974.c312448468@nixpkgs.nixlore.dev>
In-Reply-To: <26974@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#issuecomment-312448468
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get anything which improves the situation now as opposed to what might be nice to have some later date in the future?

Yes, merge nixpkgs `staging` branch into `master`.

> The initial 75,000 factor of improvement seems to be interesting enough to include regardless of whether it could be made faster in another PR.

This PR is for the `staging` branch, as it should be because it causes everything to be rebuilt. Merging it will reduce parsing time of the provided sample from 2s to 0.02s.
