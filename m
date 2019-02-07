From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apvlv: fix build with poppler 0.73.0
Date: Thu, 07 Feb 2019 21:12:35 +0000
Message-ID: <55380.c461597586@nixpkgs.nixlore.dev>
In-Reply-To: <55380@nixpkgs.nixlore.dev>
References: <55380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55380#issuecomment-461597586
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream they should properly condition which header is used by the poppler version used in the build environment.

Though this patch is completely fine to have in nixpkgs.
