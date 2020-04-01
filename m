From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pynanoleaf: init at 0.0.5
Date: Wed, 01 Apr 2020 11:53:20 +0000
Message-ID: <82962.c607204063@nixpkgs.nixlore.dev>
In-Reply-To: <82962@nixpkgs.nixlore.dev>
References: <82962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82962#issuecomment-607204063
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pynanoleaf does not have any unit tests. Force pushed skipping tests and pythonImportsCheck, hope that this is the correct way of handling this! Thanks again for the review

(sidenote: there was a dangling whitespace which presumably got included unintentionally by me after running parse-requirements.py for home-assistant, I also force pushed a clean parse-requirements run here without the dangling whitespace)
