From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Mon, 06 Apr 2020 04:14:08 +0000
Message-ID: <84377.c609555204@nixpkgs.nixlore.dev>
In-Reply-To: <84377@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#issuecomment-609555204
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pvgoran thanks for taking the time to comment. A couple questions:
- are you using the `tomcat` module in production?
- are you using `tomcat` directly as a web server, or are you using it with a reverse proxy, etc...?
- are you storing any secrets in the nix store with this module?
- what connectors and ports are you using?
