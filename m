From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fixes references to gettext properly
Date: Sun, 21 Feb 2016 14:20:35 +0000
Message-ID: <13154.c186829773@nixpkgs.nixlore.dev>
In-Reply-To: <13154@nixpkgs.nixlore.dev>
References: <13154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13154#issuecomment-186829773
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetch*` are fixed-output derivations, so they do not rebuild on changed inputs.
