From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Google compute image
Date: Tue, 30 May 2017 20:17:37 +0000
Message-ID: <26214.c304995450@nixpkgs.nixlore.dev>
In-Reply-To: <26214@nixpkgs.nixlore.dev>
References: <26214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26214#issuecomment-304995450
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed all the things and left the fetch-ssh-keys daemon for nixops back-compat as both can live side-by-side.

I don't have a clear idea of what to do with the mutableUsers option yet as this module is not really meant to be designed to be configurable in the first place.
