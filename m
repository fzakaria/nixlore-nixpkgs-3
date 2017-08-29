From: "EdwardBetts" <EdwardBetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: powerline commands fail due to a missing module
Date: Tue, 29 Aug 2017 08:35:19 +0000
Message-ID: <20167.c325594120@nixpkgs.nixlore.dev>
In-Reply-To: <20167@nixpkgs.nixlore.dev>
References: <20167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20167#issuecomment-325594120
X-GitHub-Login: EdwardBetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error, it was because I had an old copy of powerline in my home dir.
The fix is to remove ~/.local/lib/python2.7/site-packages/powerline
