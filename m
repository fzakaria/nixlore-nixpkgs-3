From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fixes
Date: Sat, 09 Sep 2017 16:10:49 +0000
Message-ID: <29136.c328286758@nixpkgs.nixlore.dev>
In-Reply-To: <29136@nixpkgs.nixlore.dev>
References: <29136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29136#issuecomment-328286758
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, `RuntimeError: dictionary changed size during iteration` is indeed what I ran into. I'll close this branch and re-retest now that #29103 is fixed.
