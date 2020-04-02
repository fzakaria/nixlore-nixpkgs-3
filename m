From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: 0.16.0-rc.2 -> 0.16.1
Date: Thu, 02 Apr 2020 18:38:02 +0000
Message-ID: <83701.c608034097@nixpkgs.nixlore.dev>
In-Reply-To: <83701@nixpkgs.nixlore.dev>
References: <83701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83701#issuecomment-608034097
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my 20.03, this crashes with:

```
(marktext:45852): GLib-GIO-ERROR **: 20:36:48.243: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

But maybe that's just a normal impurity?
