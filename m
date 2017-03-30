From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veracrypt: init at 1.19
Date: Thu, 30 Mar 2017 07:30:57 +0000
Message-ID: <24424.c290326429@nixpkgs.nixlore.dev>
In-Reply-To: <24424@nixpkgs.nixlore.dev>
References: <24424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24424#issuecomment-290326429
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the first change broke the build: https://travis-ci.org/NixOS/nixpkgs/jobs/216476198#L1575

@ndowens Any idea of why it happened?
I tried it on my machine but it didn't rebuild the package so I assumed it didn't need to because the result would be the same.
Also I couldn't find the difference between `buildInputs` and `nativeBuildInputs`.
