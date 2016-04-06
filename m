From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux config: enable the Yama LSM
Date: Wed, 06 Apr 2016 18:49:43 +0000
Message-ID: <14392.c206511131@nixpkgs.nixlore.dev>
In-Reply-To: <14392@nixpkgs.nixlore.dev>
References: <14392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14392#issuecomment-206511131
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built these kernels:
- linux_3_10
- linux_3_12
- linux_3_14
- linux_3_18
- linux_4_1
- linux_4_3
- linux_4_4
- linux_4_5

I also left the `nixos/tests` tests running for a few days, but they seem to be stuck with Tesseract doing OCR in the Chromium tests. This is on a fairly old piece of hardware, but I need to use it for other things so I won't be able to finish running those.
