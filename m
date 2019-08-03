From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Sat, 03 Aug 2019 02:04:12 +0000
Message-ID: <60396.r270441835@nixpkgs.nixlore.dev>
In-Reply-To: <60396@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#pullrequestreview-270441835
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after having a look at the code and testing it locally, this seems fine for me. However we should resolve the comment of @aszlig first, as I'm not 100% sure if that case won't happen as I'm not 100% familiar with the `buildEnv` implementation :)
