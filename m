From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crashplan: 4.8.2 -> 4.8.3
Date: Sat, 24 Jun 2017 16:15:53 +0000
Message-ID: <26807.c310848109@nixpkgs.nixlore.dev>
In-Reply-To: <26807@nixpkgs.nixlore.dev>
References: <26807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26807#issuecomment-310848109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I test this? I get an error on startup:

```
$ CrashPlanDesktop
/nix/store/hisapihmnadyfap13n9pd6q74q6s4qv3-crashplan-4.8.3-r1/bin/.CrashPlanDesktop-wrapped: line 9: /var/lib/crashplan/bin/run.conf: No such file or directory
Error: Could not find or load main class com.backup42.desktop.CPDesktop
```
