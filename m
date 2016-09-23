From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Fri, 23 Sep 2016 00:35:10 +0000
Message-ID: <18856.c249068561@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249068561
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two `struts` issues are saying we need to upgrade to 1.3.10. Seems the only use we have is in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh which is at 1.3.8. @cstrahan Could you check in to this?
