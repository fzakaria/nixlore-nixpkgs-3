From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add test for ACME
Date: Thu, 27 Jul 2017 18:49:16 +0000
Message-ID: <27683.c318452798@nixpkgs.nixlore.dev>
In-Reply-To: <27683@nixpkgs.nixlore.dev>
References: <27683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27683#issuecomment-318452798
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, indeed we may not want to advertise boulder service (and leave it in tests instead) but shouldn't we at least factor out the packages? This way seems more proper and doesn't add much in terms of maintenance (think `pkgs.mysql` without `services.mysql`).
