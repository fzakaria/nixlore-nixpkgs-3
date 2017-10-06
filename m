From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] icinga2: init at 2.7.0
Date: Fri, 06 Oct 2017 20:09:23 +0000
Message-ID: <29577.c334857617@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577#issuecomment-334857617
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest changes create a new variable for config directory separate from the one used that mkdir is ran using. It's a hack, but service runs, icinga2 node wizard works, and icinga2 service continued to run after restart. Next steps here are to enable database backend and create a web2 package that can be launched with a php-fpm service.
