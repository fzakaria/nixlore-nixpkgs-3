From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Fri, 14 Apr 2017 18:50:20 +0000
Message-ID: <5829.c294213091@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-294213091
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cheers @vcunat - I'll have to figure out how I can mount some writable storage. Any pointers?  

On another note: these rsyslog settings (the inclusion of the package and the configuration); I'm wondering if they alone will be enough to retrieve the debugging information. Moreover: is there anywhere I need to configure rsyslog's invokation? Obviously this is very early on in init (I presume) that the failure is happening. So I'm not sure if rsyslog is even going to be alive at that point - I'm used to interacting with it as a daemon. Are there any directives in the boot process that ensure such configurations will be adhered to, and thus produce the needed output?
