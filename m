From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] wxWidgets: move wxGTK-* to one wxWidgets folder
Date: Sun, 03 Jul 2016 12:48:09 +0000
Message-ID: <16192.c230151826@nixpkgs.nixlore.dev>
In-Reply-To: <16192@nixpkgs.nixlore.dev>
References: <16192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16192#issuecomment-230151826
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we might directly apply https://github.com/libgd/libgd/commit/502e4cd873c3b37b307b9f450ef827d40916c3d6 to the release, perhaps even on darwin only (to avoid depending on the tools elsewhere).
