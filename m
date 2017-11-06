From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 10.0.2 -> 10.1.1
Date: Mon, 06 Nov 2017 09:50:12 +0000
Message-ID: <31208.c342097694@nixpkgs.nixlore.dev>
In-Reply-To: <31208@nixpkgs.nixlore.dev>
References: <31208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31208#issuecomment-342097694
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to update `Gemfile` and `Gemfile.lock` and rerun `bundix`, also probably needs to update gitlab-shell, gitlab-workhorse and gitaly to the versions in the XXX_VERSION files in the sources.
