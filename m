From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not invoke wrapProgram directly, make a wrapProgramsHook
Date: Thu, 30 Jan 2020 18:18:42 +0000
Message-ID: <78792.c580385807@nixpkgs.nixlore.dev>
In-Reply-To: <78792@nixpkgs.nixlore.dev>
References: <78792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78792#issuecomment-580385807
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative approach could be to teach the wrapProgram to detect an existing wrapper and amend it if needed.
