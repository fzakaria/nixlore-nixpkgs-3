From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache: strip extra dirs.
Date: Tue, 19 Apr 2016 20:48:53 +0000
Message-ID: <14823.c212121306@nixpkgs.nixlore.dev>
In-Reply-To: <14823@nixpkgs.nixlore.dev>
References: <14823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14823#issuecomment-212121306
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do note though that there are other things than ELFs that presumably need stripping as well, such as `.a` archives and Darwin executables.
