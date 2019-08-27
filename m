From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Tue, 27 Aug 2019 10:50:53 +0000
Message-ID: <40082.c525248407@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#issuecomment-525248407
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jarjee `openssl` major version has changed a few days ago. You can explicitly pass the old version of `openssl` to `3.4` and it should preserve the old behavior.
