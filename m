From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Sun, 22 Apr 2018 03:02:56 +0000
Message-ID: <30833.c383351603@nixpkgs.nixlore.dev>
In-Reply-To: <30833@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#issuecomment-383351603
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer @FRidh I spent some time with this but am now stymied by `Could not find a version that satisfies the requirement argparse; python_version < "3.2" (from jira==1.0.10) (from versions: )`.

I see that argparse is nulled out intentionally in the pythonPackages expression, so I'm not sure how to proceed.
