From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runInLinuxVM broken on unstable
Date: Wed, 03 Jan 2018 18:09:17 +0000
Message-ID: <33378.c355083446@nixpkgs.nixlore.dev>
In-Reply-To: <33378@nixpkgs.nixlore.dev>
References: <33378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33378#issuecomment-355083446
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could be. Maybe this '"consistent read" lock' what QEMU uses is only supported on new kernels?
