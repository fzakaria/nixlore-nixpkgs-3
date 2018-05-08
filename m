From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: -Werror=format-security for default gcc flags
Date: Tue, 08 May 2018 19:58:29 +0000
Message-ID: <40182.c387523753@nixpkgs.nixlore.dev>
In-Reply-To: <40182@nixpkgs.nixlore.dev>
References: <40182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40182#issuecomment-387523753
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `hardeningDisable = [ "format" ];` or `export hardeningDisable=format`
