From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Sun, 22 Apr 2018 06:31:50 +0000
Message-ID: <30833.c383359046@nixpkgs.nixlore.dev>
In-Reply-To: <30833@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#issuecomment-383359046
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyarly argparse is part of the standard library of Python since 2.7. There is no reason for packages to any longer depend on it. The solution here is to patch the (typically) `setup.py` file to remove that dependency.
