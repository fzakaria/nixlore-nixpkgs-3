From: "petrkr" <petrkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flexibee accounting system, initial commit
Date: Fri, 15 Mar 2019 12:25:25 +0000
Message-ID: <56336.c473266217@nixpkgs.nixlore.dev>
In-Reply-To: <56336@nixpkgs.nixlore.dev>
References: <56336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56336#issuecomment-473266217
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved usr/share to root of package. Moved usr/bin to bin as hidden with postfix -wrapped (as makewrapper do). Rebased to latest master. Tested - works fine
