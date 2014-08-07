From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: Update to 3.8.0
Date: Thu, 07 Aug 2014 18:05:44 +0000
Message-ID: <3486.c51509062@nixpkgs.nixlore.dev>
In-Reply-To: <3486@nixpkgs.nixlore.dev>
References: <3486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3486#issuecomment-51509062
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just substituting `import sys` by `import sys; sys.argv[0] = ...`? Then it would go to the right place. But I have to admit, I don't understand a single line of this sed script :)
