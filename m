From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 0.187.0 -> 1.0.0
Date: Sat, 27 Jun 2015 15:39:44 +0000
Message-ID: <8421.c116089740@nixpkgs.nixlore.dev>
In-Reply-To: <8421@nixpkgs.nixlore.dev>
References: <8421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8421#issuecomment-116089740
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to update the atom package to 1.0 to try atom out, but I got this when I started atom:

```
$ cat ~/.atom/nohup.out 
[30556:0627/173018:ERROR:browser_main_loop.cc(170)] Running without the SUID sandbox! See https://code.google.com/p/chromium/wiki/LinuxSUIDSandboxDevelopment for more information on developing with the sandbox on.
[30556:0627/173018:FATAL:udev_loader.cc(36)] Check failed: false. 
[30619:0627/173018:ERROR:sandbox_linux.cc(325)] InitializeSandbox() called with multiple threads in process gpu-process
[30619:0627/173018:WARNING:file_descriptor_set_posix.cc(30)] FileDescriptorSet destroyed with unconsumed descriptors: 0/1
```

So I do not submit the patch for the update to version 1.0. I'm not really interested in using it, so this is all I can/want to contribute to this discussion. Hope it helps, though.
