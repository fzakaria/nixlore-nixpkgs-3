From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esy: init at 0.6.2 WIP
Date: Wed, 22 Jul 2020 21:41:38 +0000
Message-ID: <85835.c662712109@nixpkgs.nixlore.dev>
In-Reply-To: <85835@nixpkgs.nixlore.dev>
References: <85835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85835#issuecomment-662712109
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest changes in https://github.com/xavierzwirtz/nixpkgs/tree/esy I am able to compile and run hello-reason and esy with this derivation. I had to remove https://github.com/esy/esy/pull/988 from the derivation, it was causing the path in the esy sandbox to not include any of the paths esy injects.
