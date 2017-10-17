From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 15:59:53 +0000
Message-ID: <30434.c337279889@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337279889
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed an update which hopefully fixes Bazel's `/tmp` problems.

@edolstra , I've measured TensorFlow compile time with CUDA enabled on my machine -- 55 minutes. Seems I tend to strongly underestimate time ^_^"
