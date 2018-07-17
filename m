From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: do jumbo builds
Date: Tue, 17 Jul 2018 13:08:11 +0000
Message-ID: <43658.c405575420@nixpkgs.nixlore.dev>
In-Reply-To: <43658@nixpkgs.nixlore.dev>
References: <43658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43658#issuecomment-405575420
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it took a while to spin up the server, and there was a slow-down at the 16,000/20,000 mark, but it  looks good  from here:

```
24329.88user 2296.98system 38:56.69elapsed 1139%CPU (0avgtext+0avgdata 4137400maxresident)k
344inputs+15076664outputs (1291major+710003272minor)pagefaults 0swaps
```

I'll try the old chromium config to give a direct comparison.
