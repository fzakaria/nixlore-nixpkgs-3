From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 0.14 -> 0.16
Date: Thu, 16 Jun 2016 03:32:52 +0000
Message-ID: <16239.c226379942@nixpkgs.nixlore.dev>
In-Reply-To: <16239@nixpkgs.nixlore.dev>
References: <16239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16239#issuecomment-226379942
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with precise option types, restored backwards compatibility, and fixed assorted bugs. toJSON was not adopted because the precise option types cause various metadata to clutter up the objects.
