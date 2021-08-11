From: "ullika" <ullika@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: build fails when sandbox is enabled
Date: Wed, 11 Aug 2021 10:40:40 +0000
Message-ID: <66123.c896712667@nixpkgs.nixlore.dev>
In-Reply-To: <66123@nixpkgs.nixlore.dev>
References: <66123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66123#issuecomment-896712667
X-GitHub-Login: ullika
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem occurs whenever the MathInstaller fails (for me this was the case because there wasn't enough free disk space). I suggest to implement some kind of error handling with a more informative message or remove the "silent" switch where the MathInstaller script is run.
