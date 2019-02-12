From: "hajdak" <hajdak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fish shell displays ? instead of Powerline symbols
Date: Tue, 12 Feb 2019 13:50:06 +0000
Message-ID: <54418.c462766248@nixpkgs.nixlore.dev>
In-Reply-To: <54418@nixpkgs.nixlore.dev>
References: <54418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54418#issuecomment-462766248
X-GitHub-Login: hajdak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Highly likely. I had similar issue in Junest: https://github.com/fsquillace/junest/issues/217 . However it was simply fixed by changing locale settings. In nix such simple fix does not seem to work.
