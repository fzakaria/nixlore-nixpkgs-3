From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitolite-shell: No such file or directory
Date: Fri, 29 May 2015 15:30:33 +0000
Message-ID: <8020.c106846493@nixpkgs.nixlore.dev>
In-Reply-To: <8020@nixpkgs.nixlore.dev>
References: <8020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8020#issuecomment-106846493
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm this does not work because of 

```
FATAL: fingerprinting failed for 'keydir/kqz1c85hv3b33i030dl4phrk38j8am0w-gitolite-admin.pub'
```

And there is no `keydir` in `/var/lib/gitolite/` (as also reported in #7340).
