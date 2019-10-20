From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: remove deprecated extraSubservices option
Date: Sun, 20 Oct 2019 20:16:44 +0000
Message-ID: <71067.c544288368@nixpkgs.nixlore.dev>
In-Reply-To: <71067@nixpkgs.nixlore.dev>
References: <71067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71067#issuecomment-544288368
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Examples of NixOS modules serving over `httpd` include:
- `limesurvey`
- `mediawiki`
- `moodle`
- `wordpress`
- `zabbixWeb`

I'm hoping to land some changes in `master` before `20.03` to improve the `httpd` module and bring it up to the quality `nginx` is at. This PR is setting the stage for such PRs.
