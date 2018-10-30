From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 50 (release-18.09)
Date: Tue, 30 Oct 2018 22:04:06 +0000
Message-ID: <49464.c434486807@nixpkgs.nixlore.dev>
In-Reply-To: <49464@nixpkgs.nixlore.dev>
References: <49464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49464#issuecomment-434486807
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a critical buffer overflow in the DHCPv6 code of systemd [CVE-2018-15688](https://nvd.nist.gov/vuln/detail/CVE-2018-15688). Do we have the [patch](https://github.com/poettering/systemd/commit/49653743f69658aeeebdb14faf1ab158f1f2cb20) included?

Spotted [here](https://www.heise.de/security/meldung/Systemd-DHCPv6-Pakete-koennen-Linux-Rechner-kapern-4206800.html) (in German)
