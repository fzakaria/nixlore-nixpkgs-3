From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.swagger-spec-validator: init at 2.4.3
Date: Thu, 06 Jun 2019 20:06:03 +0000
Message-ID: <62661.c499647021@nixpkgs.nixlore.dev>
In-Reply-To: <62661@nixpkgs.nixlore.dev>
References: <62661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62661#issuecomment-499647021
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are not packaged (excluded in `setup.py`); I've switched to `doCheck=false`
