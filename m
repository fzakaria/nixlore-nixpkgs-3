From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Thu, 17 May 2018 17:21:22 +0000
Message-ID: <40525.c389943855@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-389943855
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji so I retried the build on another computer. It works fine. PR to upgrade Tensorflow submitted as  #40689. I tested that Bazel 0.13 is able to build that version of Tensorflow on that other computer. While I did run into a known race condition on my laptop, provided @GrahamcOfBorg is happy then I think we should still upgrade, because I could not reproduce this race condition and for all we know the race condition was already there in Bazel 0.12.
