From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numatop: init at 2.1
Date: Mon, 15 Apr 2019 07:01:37 +0000
Message-ID: <59501.c483131591@nixpkgs.nixlore.dev>
In-Reply-To: <59501@nixpkgs.nixlore.dev>
References: <59501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59501#issuecomment-483131591
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platform should be restricted to `x86_64-linux`. Since the tool is provided by intel it may not be intended to work on ARM.
