From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_2, linux_5_3: fixing nondeterminism
Date: Sun, 22 Sep 2019 13:50:25 +0000
Message-ID: <69222.c533883658@nixpkgs.nixlore.dev>
In-Reply-To: <69222@nixpkgs.nixlore.dev>
References: <69222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69222#issuecomment-533883658
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a slightly modified patch covering the case of undefined timestamp for kernel builds not desiring reproducibility and got it a bit more in line with the kernel style guides; https://lkml.org/lkml/2019/9/22/69 

I updated the patch in this PR to reflect the patch submitted upstream - while for the nixos case we wouldn't really care much for the case of timestamp being undefined, maybe there is some merit in keeping it more in line until/if it lands in mainline.

If reviewers are happy, I can squash them into one. Kept separately for clarity.
