From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Tue, 28 May 2019 00:50:03 +0000
Message-ID: <60499.c496327991@nixpkgs.nixlore.dev>
In-Reply-To: <60499@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#issuecomment-496327991
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notice, fixed in https://github.com/NixOS/nixpkgs/commit/99b68ffbb0b473b87c8b658df761f7c8bf97ea4e

#4370 is no problem because the upstream desktop file doesn't use an absolute path for the executable. Testing it myself it worked just fine, no symlink problems.
