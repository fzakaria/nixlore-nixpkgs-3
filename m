From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] php.buildEnv: Make the exported php package overridable, improve handling of currently enabled extensions, etc
Date: Fri, 17 Apr 2020 05:55:54 +0000
Message-ID: <85026.c615057822@nixpkgs.nixlore.dev>
In-Reply-To: <85026@nixpkgs.nixlore.dev>
References: <85026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-615057822
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin If it can read from a file to find extensions, you should be able to take the config file I pointed at from the default php attributes (`php74`, `php73`, `php72`) and get that config file. That config file will point to those extensions.
