From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Wed, 06 Aug 2025 08:38:35 +0000
Message-ID: <61575.c3158270076@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-3158270076
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seem to be mostly talking about libraries?  I'm fine with changing norms so that we encourage building both shared and static libraries by default, but that doesn't address the need for static executables, which is the ultimate reason people tend to want to use pkgsStatic.
