From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug Fix Bonanza: Triage Vulnerabilities Since 16.03 (Vulnerability Roundup 1)
Date: Sun, 25 Sep 2016 14:33:22 +0000
Message-ID: <18856.c249425031@nixpkgs.nixlore.dev>
In-Reply-To: <18856@nixpkgs.nixlore.dev>
References: <18856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18856#issuecomment-249425031
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The moodle httpd module is vulnerable. Judging by the version we have, it is pretty safe to say nobody is using it. Should we just remove it, maybe? @ecraven added it and the only update we have ever seen to it was the security work for 16.03 by @grahamc.
2.8.x is entirely unsupported by now, so a larger update would be necessary... (I have no idea whether updating to latest could be done by changing `name` and `sha256`
