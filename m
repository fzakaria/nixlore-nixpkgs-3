From: "mlen" <mlen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vsftpd: mistake in module help text. 'sslEnable' doesn't exist
Date: Sat, 15 Apr 2023 21:05:50 +0000
Message-ID: <84188.c1509968928@nixpkgs.nixlore.dev>
In-Reply-To: <84188@nixpkgs.nixlore.dev>
References: <84188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84188#issuecomment-1509968928
X-GitHub-Login: mlen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that a number of configuration options has no impact on the actual config, i.e. `ssl_tlsv1`. That option exists, but its value is never used to render the config.
