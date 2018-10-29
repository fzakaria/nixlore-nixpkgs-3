From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix #48917 by setting SYSTEMD_TIMEDATED_NTP_SERVICES
Date: Mon, 29 Oct 2018 20:17:45 +0000
Message-ID: <48919.c434063113@nixpkgs.nixlore.dev>
In-Reply-To: <48919@nixpkgs.nixlore.dev>
References: <48919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48919#issuecomment-434063113
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice what happens if you more than one NTP daemon other than `timesyncd` running? Is `timedatectl` still able to guess NTP service status?
I know it would be a setup that doesn't make much sense, but I'm curious

@peterhoeg seems the original issue mentions a problem when using another NTP daemon such as ntpd or chronyd and not using timesyncd
