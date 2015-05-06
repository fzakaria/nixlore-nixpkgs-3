From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: less-475 upstream sha256 change
Date: Wed, 06 May 2015 02:20:39 +0000
Message-ID: <7706.c99291913@nixpkgs.nixlore.dev>
In-Reply-To: <7706@nixpkgs.nixlore.dev>
References: <7706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7706#issuecomment-99291913
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bah, didn't notice this issue before opening https://github.com/NixOS/nixpkgs/pull/7721. Anyway, I worked out the diff in that PR. Maybe we should indeed revert to an earlier `less` release if these aren't supposed to be stable releases.
