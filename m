From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Wed, 26 Feb 2020 14:30:49 +0000
Message-ID: <80952.c591454879@nixpkgs.nixlore.dev>
In-Reply-To: <80952@nixpkgs.nixlore.dev>
References: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952#issuecomment-591454879
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is quite interesting. I ran into a similar issue after having upgraded a machine from 19.09 to 20.03 with an Android app but haven't got time to look into this yet. This might be related to an OpenSSL update.

Thanks for the PR and comments, I'm going to look into what's causing this ASAP.

I agree with @emilazy that we should probably move to Mozilla's recommendations.
