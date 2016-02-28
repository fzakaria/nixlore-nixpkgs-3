From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Style and shellchecks
Date: Sun, 28 Feb 2016 13:58:50 +0000
Message-ID: <13543.c189878079@nixpkgs.nixlore.dev>
In-Reply-To: <13543@nixpkgs.nixlore.dev>
References: <13543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13543#issuecomment-189878079
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm No, neither of those are correct. It's checking whether the variable is set, not for whether it's empty.
