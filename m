From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow crashes on GPU
Date: Sun, 01 Sep 2019 21:13:29 +0000
Message-ID: <67257.c526953354@nixpkgs.nixlore.dev>
In-Reply-To: <67257@nixpkgs.nixlore.dev>
References: <67257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67257#issuecomment-526953354
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked linkage but didn't notice anything strange.

What is `libnvidia-fatbinaryloader.so`?

EDIT: I see this is a dependency of `libcuda.so`.
