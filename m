From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel: wrap to keep java available at runtime
Date: Thu, 02 Mar 2017 02:58:02 +0000
Message-ID: <23288.c283541637@nixpkgs.nixlore.dev>
In-Reply-To: <23288@nixpkgs.nixlore.dev>
References: <23288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23288#issuecomment-283541637
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But in any case - if bazel copies gcc and java into itself, those will need to be kept as propagated nix dependencies too.
