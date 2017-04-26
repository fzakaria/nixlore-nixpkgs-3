From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Remove hack around long-fixed bug
Date: Wed, 26 Apr 2017 00:33:07 +0000
Message-ID: <25226.c297203933@nixpkgs.nixlore.dev>
In-Reply-To: <25226@nixpkgs.nixlore.dev>
References: <25226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25226#issuecomment-297203933
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't it in fact rebuild on every platform, as on non-i686 that turns an empty string to a non-existing attribute (which in turns changes the variable from empty string to an unset environment variable).
