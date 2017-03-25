From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3 does not start with SDDM
Date: Sat, 25 Mar 2017 09:14:22 +0000
Message-ID: <24298.c289199726@nixpkgs.nixlore.dev>
In-Reply-To: <24298@nixpkgs.nixlore.dev>
References: <24298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24298#issuecomment-289199726
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't see any indication of problems in the log, except for:
```
display-manager.service: Main process exited, code=exited, status=1/FAILURE
```

You may want to try lightdm; IMHO it's the least problematic one.  However, if you tried three already, it seems likely it's not in display manager at all.
