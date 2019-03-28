From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: 2.3.5 -> 2.3.5.1
Date: Thu, 28 Mar 2019 14:08:37 +0000
Message-ID: <58483.c477610445@nixpkgs.nixlore.dev>
In-Reply-To: <58483@nixpkgs.nixlore.dev>
References: <58483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58483#issuecomment-477610445
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A propos release-18.09: Should we apply [dovecot/core@578cf77](https://github.com/dovecot/core/commit/578cf77e84b3d25e2f95f08133a2b0b212aa77cc) and [dovecot/core@696320b](https://github.com/dovecot/core/commit/696320b0f3644e928a9d0c71c063f603c3792dbb) as patches or upgrade from 2.3.4.1 to 2.3.5.1?

If it is possible to patch the newly discovered security issues with a reasonable amount of effort, then that would be preferable. If patching the issues is too hard, then a full update is fine, too.
