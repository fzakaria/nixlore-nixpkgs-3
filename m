From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: keep source files for IDE support
Date: Mon, 02 May 2016 16:58:43 +0000
Message-ID: <15155.c216292303@nixpkgs.nixlore.dev>
In-Reply-To: <15155@nixpkgs.nixlore.dev>
References: <15155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15155#issuecomment-216292303
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add a bit of `lndir` magic (like in https://github.com/NixOS/nixpkgs/issues/15011#issuecomment-215151047), and you can have several outputs and `JAVA_HOME` pointing to their combination. (surely, concrete editor has to be updated with proper `JAVA_HOME` setting)
