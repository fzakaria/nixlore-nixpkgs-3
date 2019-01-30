From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/httpd: rename apache log files to have a .log file extension
Date: Wed, 30 Jan 2019 23:46:34 +0000
Message-ID: <54529.c459157154@nixpkgs.nixlore.dev>
In-Reply-To: <54529@nixpkgs.nixlore.dev>
References: <54529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54529#issuecomment-459157154
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't account for virtual hosts as those log files don't end in _log but instead the host name.
