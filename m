From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Separate NixOS lib and nixpkgs lib
Date: Fri, 19 May 2017 06:45:39 +0000
Message-ID: <19153.c302622915@nixpkgs.nixlore.dev>
In-Reply-To: <19153@nixpkgs.nixlore.dev>
References: <19153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19153#issuecomment-302622915
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the module system nice to be able to use outside of NixOS, for example in defining a user environment (see https://github.com/rycee/home-manager for instance), so I'd like to see it continue to be available from the main Nixpkgs `lib`. I don't see it as being NixOS specific.
