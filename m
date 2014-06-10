From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use pam_env to properly setup system-wide env
Date: Tue, 10 Jun 2014 12:13:41 +0000
Message-ID: <2692.c45605507@nixpkgs.nixlore.dev>
In-Reply-To: <2692@nixpkgs.nixlore.dev>
References: <2692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2692#issuecomment-45605507
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging #2688 is never a good idea. It can be worked around by adding the relevant variable to `sudoers` as I suggested in #2688. This might be indeed a good idea to fix the installation ISO right away.
