From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use makeLibraryPath
Date: Sun, 01 May 2016 10:15:16 +0000
Message-ID: <15128.c216032736@nixpkgs.nixlore.dev>
In-Reply-To: <15128@nixpkgs.nixlore.dev>
References: <15128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15128#issuecomment-216032736
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I haven't noticed this PR and went with my own fix! That said, `--set` would be incorrect here -- it would stop Firefox from getting OpenGL libraries. I'm not sure about `lib64` part -- have you checked that no library from the list has the directory?
