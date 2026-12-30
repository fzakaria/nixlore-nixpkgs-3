From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gettext: questionable vendored binary blob
Date: Wed, 30 Dec 2026 05:51:52 +0000
Message-ID: <596598.c8211559095@nixpkgs.nixlore.dev>
In-Reply-To: <596598@nixpkgs.nixlore.dev>
References: <596598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596598#issuecomment-8211559095
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: https://gitweb.git.savannah.gnu.org/gitweb/?p=gettext.git;a=commitdiff;h=1bda6586b87f7e258c16bd0dca5c43048b9920a9 (mirror: https://github.com/autotools-mirror/gettext/commit/1bda6586b87f7e258c16bd0dca5c43048b9920a9)

This one file should probably just be removed, but for context it would be a `lib.sourceTypes.binaryBytecode`
