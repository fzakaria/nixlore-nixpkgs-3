From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: make shell string longer
Date: Tue, 20 Oct 2015 13:45:30 +0000
Message-ID: <10493.c149572724@nixpkgs.nixlore.dev>
In-Reply-To: <10493@nixpkgs.nixlore.dev>
References: <10493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10493#issuecomment-149572724
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried contacting upstream? Using 64 here instead of (possibly overkill but presumably always safe) PATH_MAX or vcunat's fix is just asking for trouble down the line.
