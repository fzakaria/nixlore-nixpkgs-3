From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add pam_wheel
Date: Wed, 30 Jul 2014 15:11:15 +0000
Message-ID: <2670.c50628278@nixpkgs.nixlore.dev>
In-Reply-To: <2670@nixpkgs.nixlore.dev>
References: <2670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2670#issuecomment-50628278
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, why would it break `su` in screen? If you're in the wheel group, then loginuid would be set to a uid in the wheel group...
