From: "vanceism7" <vanceism7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Mon, 07 Oct 2019 03:45:25 +0000
Message-ID: <70548.c538829179@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-538829179
X-GitHub-Login: vanceism7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output for the first command is this:
```
method return time=1570419833.287655 sender=:1.10 -> destination=:1.51 serial=93 reply_serial=2
   string "yes"
```

The second command seems to be going through the motions of hibernate (similar to the whisker menu), but turning back on is still going through a regular start up sequence
