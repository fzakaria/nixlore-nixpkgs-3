From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Tue, 28 Apr 2020 14:00:26 +0000
Message-ID: <85021.c620626299@nixpkgs.nixlore.dev>
In-Reply-To: <85021@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#issuecomment-620626299
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 2020.421.0 with some tiny fixes.

> OpenGL is impure and sometimes does not work on non NixOS: see https://github.com/guibou/nixGL for a possible solution.

I checked nixGL and it run successfully in my lubuntu VM, without display or audio problem.
Well, I don't think the OpenGL issue should be solved by package itself, since hard-coding drivers is a bad idea.

@cole-h What do you think?
