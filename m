From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 02 Apr 2020 17:20:49 +0000
Message-ID: <61253.c607981001@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-607981001
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @veprbl. Reordered commits. Re:imgaug, I don't know yet, but my guess is it's hardware dependent. imgaug tests definitely stalls on my Intel i7-9800X, which supports AVX-512 instructions. I'm now building on an Intel i7-5820K, which supports AVX2 but not 512. My guess is it will succeed--I've encountered this issue before with scikit-learn.
