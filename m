From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: add a proper throw
Date: Sun, 04 Aug 2019 09:03:45 +0000
Message-ID: <65917.c517986419@nixpkgs.nixlore.dev>
In-Reply-To: <65917@nixpkgs.nixlore.dev>
References: <65917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65917#issuecomment-517986419
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the practical issue was worked around by `or ""` in the `version` part already, I believe.  EDIT: my point was to hide the error until `meta.platforms` can be inspected and trigger the normal throw message, but I don't particularly care.
