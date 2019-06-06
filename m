From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.swagger-spec-validator: init at 2.4.3
Date: Thu, 06 Jun 2019 22:24:43 +0000
Message-ID: <62661.c499690304@nixpkgs.nixlore.dev>
In-Reply-To: <62661@nixpkgs.nixlore.dev>
References: <62661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62661#issuecomment-499690304
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests are not packaged

In these cases I tend to use `fetchFromGitHub` to grab the source instead - usually the authors keep tags corresponding to version numbers.
