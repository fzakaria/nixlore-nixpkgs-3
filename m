From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdris2: use python3 for #74295
Date: Wed, 27 Nov 2019 23:34:37 +0000
Message-ID: <74373.c559285835@nixpkgs.nixlore.dev>
In-Reply-To: <74373@nixpkgs.nixlore.dev>
References: <74373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74373#issuecomment-559285835
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that doesn't seem to work is notifications.  No matter where I placed `glib` and `libnotify` (e.g., `buildInputs`, `nativeBuildInputs`, etc.) I couldn't get them to work.

I'm not a Python programmer so if there are any more Python-specific changes that need to be made I'd appreciate patches.  Thank you.
