From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate away from outdated vala versions
Date: Wed, 20 Dec 2017 04:02:39 +0000
Message-ID: <32800.c352958979@nixpkgs.nixlore.dev>
In-Reply-To: <32800@nixpkgs.nixlore.dev>
References: <32800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32800#issuecomment-352958979
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, why not just change  `finalterm` and `vanubi` to `vala_0_38` and mark them with `meta.broken = true`?
