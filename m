From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terminal broken under NixOS-17.09.2826.5141f28405e
Date: Tue, 30 Jan 2018 15:38:48 +0000
Message-ID: <34364.c361632457@nixpkgs.nixlore.dev>
In-Reply-To: <34364@nixpkgs.nixlore.dev>
References: <34364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34364#issuecomment-361632457
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fix was to:
1. create a copy of the directory.
2. Fix the filenames.
3. Let `TERMINFO_DIRS` point to the copy.
