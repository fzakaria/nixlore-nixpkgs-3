From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Wed, 10 May 2017 01:20:48 +0000
Message-ID: <25620.c300346679@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-300346679
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a solution with the help of @cleverca22: https://gist.github.com/nh2/dbf8eb5801d9d221ef7a51c11c17bb89#file-working-with-tests-nix

I still get the error

```
# gluster system:: execute georep-sshkey.py node-generate .
Unable to end. Error : Success
```

but will hopefully fix that too, an then PR the whole thing.
