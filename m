From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcron: 3.1.2 -> 3.2.1
Date: Thu, 02 Mar 2017 09:38:37 +0000
Message-ID: <23320.c283604339@nixpkgs.nixlore.dev>
In-Reply-To: <23320@nixpkgs.nixlore.dev>
References: <23320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23320#issuecomment-283604339
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.fcron.enable = true;
```

The module fails to start on my system (stops with 0 after being started)

```
Mar 02 10:37:31 turingmachine systemd[1]: Starting fcron daemon...
Mar 02 10:37:31 turingmachine fcron-pre-start[9395]: 2017-03-02 10:37:31 ERROR user "fcron" is not in passwd file. Aborting.: Success
Mar 02 10:37:31 turingmachine fcron-pre-start[9395]: 2017-03-02 10:37:31 ERROR fcron child aborted: this does not affect the main fcron daemon, but
Mar 02 10:37:31 turingmachine systemd[1]: Started fcron daemon.

```
