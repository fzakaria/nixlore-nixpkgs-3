From: "robbinch" <robbinch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix: init at 0.9.
Date: Wed, 23 Sep 2015 01:13:41 +0000
Message-ID: <9994.c142466924@nixpkgs.nixlore.dev>
In-Reply-To: <9994@nixpkgs.nixlore.dev>
References: <9994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9994#issuecomment-142466924
X-GitHub-Login: robbinch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the cause but don't really understand the reason.

Turns out configure script has to be run with `bash ./configure` instead of just `./configure`.
