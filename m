From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: update packages
Date: Fri, 22 Mar 2019 20:52:15 +0000
Message-ID: <58131.c475778624@nixpkgs.nixlore.dev>
In-Reply-To: <58131@nixpkgs.nixlore.dev>
References: <58131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58131#issuecomment-475778624
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this doesn't build when including system images; `system-images-google_apis_playstore.nix` is somehow using "28" as the key for "Q" images. This is probably in the XSLT, so I'll take a look in there.
