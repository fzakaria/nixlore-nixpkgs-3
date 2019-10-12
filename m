From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: add patch for CVE-2019-9959
Date: Sat, 12 Oct 2019 23:46:47 +0000
Message-ID: <71046.c541370244@nixpkgs.nixlore.dev>
In-Reply-To: <71046@nixpkgs.nixlore.dev>
References: <71046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71046#issuecomment-541370244
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle Usually we apply fix to master first and then "git cherry-pick -x" to the stable branch.
