From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert removal of `linux_testing_bcachefs` from "linux: remove versions unmaintained upstream"
Date: Mon, 09 Jul 2018 19:04:38 +0000
Message-ID: <43257.c403586800@nixpkgs.nixlore.dev>
In-Reply-To: <43257@nixpkgs.nixlore.dev>
References: <43257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43257#issuecomment-403586800
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am quite out of the loop on whatever the kernel support cycle is and entails, but that's quite a regression to me, and the presented reasoning doesn't impress me in the slightest.

Yes, bcachefs is currently only present for 4.15. Yes, that version may be unmaintained and, in general, bcachefs is quite a non-standard little tested feature. But still, it was in stable NixOS for quite some time, always lagging behind a bit. No, dropping it out of nowhere because you found out it lags behind once again is not acceptable. We know what we are doing, thank you. We don't really have an option other than to use it on 4.15. Now bring it back, as we have no other option of using it. If you hold something substantial against shipping it in stable, let's discuss it and consider dropping it for the next release, but not now.
