From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htp: init at 1.19
Date: Mon, 28 Dec 2026 09:08:31 +0000
Message-ID: <608082.c8145246230@nixpkgs.nixlore.dev>
In-Reply-To: <608082@nixpkgs.nixlore.dev>
References: <608082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608082#issuecomment-8145246230
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228090831.e_jnuhuAcohudqiAywV2zFOXVsJ1nr_jLVU_-AqDyNo@z>

I have nothing against either the contributor or the author of `htp`, but I do wonder whether it's a good idea to add software to `nixpkgs` that hasn't been updated in over a decade, particularly from a security perspective.

While the maintenance burden is likely to be minimal given the lack of upstream activity, and although `htp` is also available in other distros (https://repology.org/project/htp/versions), I think it's still worth raising the question.

@vsannier, what's your motivation behind this PR? Is there a particular use case for `htp`?
