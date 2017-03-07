From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, firefox-bin: 51.0.1 -> 52.0, firefox-esr: 45.7esr -> 52.0esr
Date: Tue, 07 Mar 2017 15:22:33 +0000
Message-ID: <23599.c284752239@nixpkgs.nixlore.dev>
In-Reply-To: <23599@nixpkgs.nixlore.dev>
References: <23599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23599#issuecomment-284752239
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. For easy of cherry-picking, it would be nice to put ESR updates into a separate commit. (For instance, we definitely don't want to update the ESR to a new major version in the stable branch.)
