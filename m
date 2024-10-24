From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Thu, 24 Oct 2024 01:21:23 +0000
Message-ID: <28910.c2434008746@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-2434008746
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tend to disagree.

If there are too much phases to disable, just use a custom `build.sh` script.
