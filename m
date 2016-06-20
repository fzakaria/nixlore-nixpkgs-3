From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient service: use `environment.etc`
Date: Mon, 20 Jun 2016 20:50:51 +0000
Message-ID: <16352.c227265339@nixpkgs.nixlore.dev>
In-Reply-To: <16352@nixpkgs.nixlore.dev>
References: <16352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16352#issuecomment-227265339
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22: Thanks! Good point with the restarts. I've amended the commit to include the configuration file to the restart triggers of the ddclient service.
