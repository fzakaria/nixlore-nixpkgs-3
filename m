From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: split utilities to a bin output
Date: Fri, 22 Jun 2018 10:23:50 +0000
Message-ID: <42193.r131144278@nixpkgs.nixlore.dev>
In-Reply-To: <42193@nixpkgs.nixlore.dev>
References: <42193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42193#pullrequestreview-131144278
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most people expect `out` to contain those binaries, and they won't know to look for `bin`. That name feels wee not non-descriptive.
