From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd lacks crypto module?
Date: Sat, 25 Feb 2017 14:52:37 +0000
Message-ID: <23166.c282488745@nixpkgs.nixlore.dev>
In-Reply-To: <23166@nixpkgs.nixlore.dev>
References: <23166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23166#issuecomment-282488745
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any more insight into this, sorry.
I don't see any changes in 4.10 that would do this to you...

However, @shlevy, it seems `CPU_NOTIFIER_ERROR_INJECT` is gone in 4.10. When you build the config, it prints the following:

```
warning: unused option: CPU_NOTIFIER_ERROR_INJECT
```

That should not cause any issue with the crypto modules, just noticed it when I built 4.10.
