From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: gsutil does not work
Date: Thu, 13 Feb 2020 10:46:48 +0000
Message-ID: <79754.c585664825@nixpkgs.nixlore.dev>
In-Reply-To: <79754@nixpkgs.nixlore.dev>
References: <79754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79754#issuecomment-585664825
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this only seems to come up in `MaybeCheckForAndOfferSoftwareUpdate`. I think we plausibly just want to remove that function.
