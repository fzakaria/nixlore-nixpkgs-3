From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.releases: init at 1.6.1
Date: Tue, 30 Jul 2019 22:24:13 +0000
Message-ID: <63237.c516618801@nixpkgs.nixlore.dev>
In-Reply-To: <63237@nixpkgs.nixlore.dev>
References: <63237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63237#issuecomment-516618801
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of the dependencies haven't been maintained in a while, and are hard to test...... I'm just going to close this. If `azure-cli` does need this, I'm just going to patch it out... all it helps with, is generating documentation which we don't care too much about.
