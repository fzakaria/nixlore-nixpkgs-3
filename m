From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/httpd: improve security in configuration file
Date: Thu, 07 Feb 2019 20:08:33 +0000
Message-ID: <55410.c461577491@nixpkgs.nixlore.dev>
In-Reply-To: <55410@nixpkgs.nixlore.dev>
References: <55410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55410#issuecomment-461577491
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil 

https://security.stackexchange.com/questions/56955/is-the-http-trace-method-a-security-vulnerability
> One of the wisest security principles says that what is unused should be disabled.

https://www.owasp.org/index.php/Cross_Site_Tracing
> The TRACE method, while apparently harmless, can be successfully leveraged in some scenarios to steal legitimate users' credentials.

The option can be turned back on in `services.httpd.extraConfig` if needed.
