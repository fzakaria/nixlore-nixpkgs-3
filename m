From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] appimageTools: add a new buildAppImage wrapper
Date: Thu, 12 Mar 2020 13:41:39 +0000
Message-ID: <82158.c598191973@nixpkgs.nixlore.dev>
In-Reply-To: <82158@nixpkgs.nixlore.dev>
References: <82158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82158#issuecomment-598191973
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in that case this should be a new library function, plus some changes to the existing packages to make use of that function - instead of the addition of `appimage-packages.nix` with some "template packages", as proposed in this PR.
