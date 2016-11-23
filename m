From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab service: fix syntax highlighting
Date: Wed, 23 Nov 2016 15:46:27 +0000
Message-ID: <20653.c262551621@nixpkgs.nixlore.dev>
In-Reply-To: <20653@nixpkgs.nixlore.dev>
References: <20653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20653#issuecomment-262551621
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! So this isn't a functionality change in the package, it's purely accounting for a shortcoming in the editor when it sees this file.

In that case, I sort of agree with @teh. I use /* in several files, including ones that would cause mass rebuilds on Darwin, for example, and it seems shitty to have to change their hash just because one editor is parsing this wrong.
