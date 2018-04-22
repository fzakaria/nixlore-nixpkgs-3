From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtmultimedia broken on darwin by gstreamer update
Date: Sun, 22 Apr 2018 08:46:41 +0000
Message-ID: <39289.c383365587@nixpkgs.nixlore.dev>
In-Reply-To: <39289@nixpkgs.nixlore.dev>
References: <39289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39289#issuecomment-383365587
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think reverting is a good option still because this breaks a lot of packages, there is no clear fix and the patch wasn't tested at all by OfBorg when being reviewed.
