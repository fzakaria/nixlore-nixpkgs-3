From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix #48917 by setting SYSTEMD_TIMEDATED_NTP_SERVICES
Date: Tue, 30 Oct 2018 01:36:57 +0000
Message-ID: <48919.c434140512@nixpkgs.nixlore.dev>
In-Reply-To: <48919@nixpkgs.nixlore.dev>
References: <48919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48919#issuecomment-434140512
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems the original issue mentions a problem when using another NTP daemon such as ntpd or chronyd and not using timesyncd

Correct @cobweb, but this PR sets the variable for timesyncd too.
