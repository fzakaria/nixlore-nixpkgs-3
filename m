From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: patch runfiles.bash to include defaultShellPath in PATH
Date: Thu, 02 Aug 2018 08:21:00 +0000
Message-ID: <44079.c409846521@nixpkgs.nixlore.dev>
In-Reply-To: <44079@nixpkgs.nixlore.dev>
References: <44079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44079#issuecomment-409846521
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn’t add workarounds for potentially breaking stuff, especially if the original upstream issue has been fixed.
