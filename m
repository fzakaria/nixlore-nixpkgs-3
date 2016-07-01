From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add system-wise kbd search path
Date: Fri, 01 Jul 2016 12:22:39 +0000
Message-ID: <16642.c229933205@nixpkgs.nixlore.dev>
In-Reply-To: <16642@nixpkgs.nixlore.dev>
References: <16642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16642#issuecomment-229933205
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, indeed, sounds not nice. I can instead move console fonts to a dedicated `buildEnv`-linked path. Where can I add such a path? I consider `/run/current-system/kbd` now.
