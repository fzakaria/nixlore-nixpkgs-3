From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release.nix: make Darwin builds do more
Date: Wed, 06 Jan 2016 14:24:22 +0000
Message-ID: <12180.c169334991@nixpkgs.nixlore.dev>
In-Reply-To: <12180@nixpkgs.nixlore.dev>
References: <12180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12180#issuecomment-169334991
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to have darwin builders for two concurrent jobs only and now there are for 12. That should help, as the speed of feedback is important, I believe.
