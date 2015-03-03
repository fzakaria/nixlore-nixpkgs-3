From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce: 4.10 -> 4.12
Date: Tue, 03 Mar 2015 10:28:48 +0000
Message-ID: <6610.c76921424@nixpkgs.nixlore.dev>
In-Reply-To: <6610@nixpkgs.nixlore.dev>
References: <6610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6610#issuecomment-76921424
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps this could be fixed:

```
(xfce4-session:942): xfce4-session-WARNING **: Failed to running discard command "/bin/true": Failed to execute child process "/bin/true" (No such file or directory)
```

Heh, "Failed to running" sounds wrong by itself :-)
