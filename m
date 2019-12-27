From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: 3.0.3 -> 3.1.1
Date: Fri, 27 Dec 2019 21:43:07 +0000
Message-ID: <76384.r336876531@nixpkgs.nixlore.dev>
In-Reply-To: <76384@nixpkgs.nixlore.dev>
References: <76384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76384#pullrequestreview-336876531
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be Ok. I'm not sure why you copied the dependencies for the buildInputs. Because this is an override of bitwig-studio1 you also depend on all its dependencies, so I don't see a benefit on putting them in there again.
