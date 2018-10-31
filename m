From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: hostapd: extend module to allow multiple APs.
Date: Wed, 31 Oct 2018 04:59:23 +0000
Message-ID: <49171.c434561482@nixpkgs.nixlore.dev>
In-Reply-To: <49171@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171#issuecomment-434561482
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I went for it. This actually lets me simplify the dependency list now that the bridge dependency is explicit. I rebooted my machine a bunch of times an observed stable bring-up of everything.

Since it's a separate commit, it will be easy to back out if there are issues.
