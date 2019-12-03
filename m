From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: sleep in between executing things periodically inside the vm
Date: Tue, 03 Dec 2019 07:15:58 +0000
Message-ID: <74868.c561034163@nixpkgs.nixlore.dev>
In-Reply-To: <74868@nixpkgs.nixlore.dev>
References: <74868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74868#issuecomment-561034163
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @flokli this is not the right approach. The perl test driver uses the `retry` primitive to loop with intervals between the retrys. Yesterday i started converting the python test driver functions to the same style, which will also fix the problems this PR tackles. Would you be fine with closing this PR and waiting for my PR?
