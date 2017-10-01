From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] samtools: 1.5.0 -> 1.6.0
Date: Sun, 01 Oct 2017 07:42:13 +0000
Message-ID: <29963.c333359647@nixpkgs.nixlore.dev>
In-Reply-To: <29963@nixpkgs.nixlore.dev>
References: <29963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29963#issuecomment-333359647
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please review my changes.

samtools and bcftools install some python and perl scripts. We do not even depend on python, and I have not checked that perl scripts have all the necessary dependencies to run. This can be left as is until someone needs them.
