From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: fix extraIntegrations
Date: Mon, 01 Jul 2019 15:29:42 +0000
Message-ID: <63864.c507313534@nixpkgs.nixlore.dev>
In-Reply-To: <63864@nixpkgs.nixlore.dev>
References: <63864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63864#issuecomment-507313534
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg I switched the doc string (python -> pythonPackages) and removed the comment about needing to override python. The python interpreter will come from the pythonPackages supplied rather than implying it should be something else.
