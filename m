From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix build of 3 perl packages with ld-is-cc-hook
Date: Tue, 19 Dec 2017 07:17:28 +0000
Message-ID: <32830.c352659829@nixpkgs.nixlore.dev>
In-Reply-To: <32830@nixpkgs.nixlore.dev>
References: <32830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32830#issuecomment-352659829
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A setup hook would have been necessary only as a propagated build input, but this PR uses it in non propagated ways. Nevertheless, it is easier to add, more noticeable as a kludge, and easier to remove: https://github.com/NixOS/nixpkgs/pull/27415#issuecomment-352659478
