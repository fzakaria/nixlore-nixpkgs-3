From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Tue, 19 Mar 2019 19:14:09 +0000
Message-ID: <55959.c474533821@nixpkgs.nixlore.dev>
In-Reply-To: <55959@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#issuecomment-474533821
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commit fixes a regression I discovered that's present in master (and presumably 19.03). It can be easily worked around by depending on `vulkan-headers` directly. Perhaps we should be using `propagatedBuildInputs` for that in the first place?
