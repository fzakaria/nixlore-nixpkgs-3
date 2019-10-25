From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po4a build stuck in busyloop with services.sssd.enable
Date: Fri, 25 Oct 2019 15:07:10 +0000
Message-ID: <71296.c546392251@nixpkgs.nixlore.dev>
In-Reply-To: <71296@nixpkgs.nixlore.dev>
References: <71296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71296#issuecomment-546392251
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One can apparently just remove Po4a from sssd build inputs, not sure what we would be missing this way.
