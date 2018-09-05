From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Wed, 05 Sep 2018 13:51:30 +0000
Message-ID: <46056.c418738470@nixpkgs.nixlore.dev>
In-Reply-To: <46056@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#issuecomment-418738470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why: when this condition holds, the libraries will be basically the same as the separately built ones, so it seems suitable to de-duplicate.  I originally tried that by default, but there were down-sides so I only kept it conditional https://github.com/NixOS/nixpkgs/pull/46056#discussion_r215058084
