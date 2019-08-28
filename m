From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow crashes on GPU
Date: Wed, 28 Aug 2019 14:46:39 +0000
Message-ID: <67257.c525779040@nixpkgs.nixlore.dev>
In-Reply-To: <67257@nixpkgs.nixlore.dev>
References: <67257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-525779040
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c00w Sure did. Without LD_PRELOAD, cuda does not find any GPU.
