From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FAT32 partition issues on sd-image-based images
Date: Wed, 28 Nov 2018 23:50:21 +0000
Message-ID: <51158.c442650957@nixpkgs.nixlore.dev>
In-Reply-To: <51158@nixpkgs.nixlore.dev>
References: <51158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51158#issuecomment-442650957
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah cool. I had noticed the `Start (0) does not point to parent` errors at some point last year but since no real world driver actually cares about those fields and as the mtools project didn't have much activity back then, I had ignored the problem.

Might be worth to report the problem with `-b` if the project is active nowadays.
