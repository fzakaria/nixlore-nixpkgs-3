From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 10.0.2 -> 10.1.1
Date: Mon, 06 Nov 2017 09:29:13 +0000
Message-ID: <31208.c342092321@nixpkgs.nixlore.dev>
In-Reply-To: <31208@nixpkgs.nixlore.dev>
References: <31208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31208#issuecomment-342092321
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a local branch of the test (which also includes an nginx proxy in front of http://unix:/run/gitlab/gitlab-workhorse.socket which is necessary with the current module) but it times out even after 20 minutes in preStart) so I don't think it's very critical to fix it here. I can PR what I have soon,   if we want a timing-out-test rather than a broken one.

I'm currently refactoring secret handling to allow a safe, filed-based solution,
