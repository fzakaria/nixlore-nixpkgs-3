From: "amirshavit" <amirshavit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost 170: init at 1.70.0
Date: Tue, 16 Apr 2019 12:45:45 +0000
Message-ID: <59602.c483643978@nixpkgs.nixlore.dev>
In-Reply-To: <59602@nixpkgs.nixlore.dev>
References: <59602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59602#issuecomment-483643978
X-GitHub-Login: amirshavit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boost 1.70 introduces several breaking changes (unfortunately not all are trivially spottable in the changelog). IMO disabling the CMake configuration files will cause harm in the longer term.
