From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avahi-daemon is stopped after suspend/resume cycle
Date: Thu, 13 Oct 2016 21:49:21 +0000
Message-ID: <19525.c253649017@nixpkgs.nixlore.dev>
In-Reply-To: <19525@nixpkgs.nixlore.dev>
References: <19525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19525#issuecomment-253649017
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment one line above:

```
        # Receive restart event after resume
        partOf = [ "post-resume.target" ];
```

suggests that this should cause avahi to be started after resume.
