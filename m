From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP pythonPackages.scipy: 0.16.1 -> 0.17.0
Date: Tue, 05 Jan 2016 18:10:08 +0000
Message-ID: <12129.c169085267@nixpkgs.nixlore.dev>
In-Reply-To: <12129@nixpkgs.nixlore.dev>
References: <12129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12129#issuecomment-169085267
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were getting segfaults with openblas a few months ago which forced us to use ATLAS until they were resolved; is this related?

Also, in my experience, changing to new versions of numpy and pandas (even just patch versions) often cause failures in depending libraries due to backwards incompatibilities. It might be better to retain both versions.
