From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: fixes for KRACK
Date: Mon, 16 Oct 2017 11:33:36 +0000
Message-ID: <30468.c336860043@nixpkgs.nixlore.dev>
In-Reply-To: <30468@nixpkgs.nixlore.dev>
References: <30468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30468#issuecomment-336860043
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ArdaXi, for patches like this we typically want to use `fetchpatch` instead of bringing the patches in to our repo. I've already made the change using fetchpatch, and will be pushing shortly. Thank you a lot for being on top of it, and getting these patches in so quickly!
