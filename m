From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle() gives inaccurate hint on how to install "gpg"
Date: Fri, 30 Jan 2015 05:52:42 +0000
Message-ID: <1126.c72157584@nixpkgs.nixlore.dev>
In-Reply-To: <1126@nixpkgs.nixlore.dev>
References: <1126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1126#issuecomment-72157584
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just modify command-not-found to use attribute names? This would remove the ambiguity and boost performance.
