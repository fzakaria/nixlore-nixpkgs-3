From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Sun, 15 Oct 2017 20:08:02 +0000
Message-ID: <30434.c336737791@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336737791
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra ~20 minutes for pure CPU build and ~35 for CUDA-enabled one on my machine -- this is very subjective though, I didn't get any measurements.

EDIT: this is on Intel(R) Core(TM) i7-4710MQ CPU @ 2.50GHz (Haswell laptop-grade i7).
