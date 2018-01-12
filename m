From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-lint: fix
Date: Fri, 12 Jan 2018 23:42:05 +0000
Message-ID: <33809.c357384779@nixpkgs.nixlore.dev>
In-Reply-To: <33809@nixpkgs.nixlore.dev>
References: <33809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33809#issuecomment-357384779
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-a` means to query available packages (with a regex), it's not supposed to mean `-A` which would mean to query an attribute.
