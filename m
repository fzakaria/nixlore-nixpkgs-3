From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting multiple x sessions
Date: Sun, 29 Mar 2020 08:00:14 +0000
Message-ID: <83646.c605600416@nixpkgs.nixlore.dev>
In-Reply-To: <83646@nixpkgs.nixlore.dev>
References: <83646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83646#issuecomment-605600416
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with `services.xserver.exportConfiguration = true;` it looks like it still kills the previous X session though.
