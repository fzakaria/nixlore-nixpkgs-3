From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: Add patch to fix TLS / TTLS certificate verification
Date: Mon, 10 Mar 2014 21:09:06 +0000
Message-ID: <1913.c37234630@nixpkgs.nixlore.dev>
In-Reply-To: <1913@nixpkgs.nixlore.dev>
References: <1913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1913#issuecomment-37234630
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just cherry-pick from wpa_supplicant's master [repo]. I guess 2.1 will be the only release with changed behavior in this way, so IMO that's why the patch -- for restoring the consistency even for our 2.1.

[repo] http://hostap.epitest.fi/cgit/hostap/commit/?id=b62d5b5450101676a0c05691b4bcd94e11426397
