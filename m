From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Tue, 23 May 2017 10:25:58 +0000
Message-ID: <25955.c303357062@nixpkgs.nixlore.dev>
In-Reply-To: <25955@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#issuecomment-303357062
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct; I *do* consider #24717 a bug.  It's still possible to map over the custom set and amend `meta.outputsToInstall`, as an example workaround.
