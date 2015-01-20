From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 404 | debootstrap: 1.0.64.tar.xz -> 1.0.66.tar.gz
Date: Tue, 20 Jan 2015 15:53:03 +0000
Message-ID: <5548.c70676016@nixpkgs.nixlore.dev>
In-Reply-To: <5548@nixpkgs.nixlore.dev>
References: <5548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5548#issuecomment-70676016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither can I. I don't like the build log, but it seems the same before and after update.

```
...
chown: invalid user: 'root:kmem'
makedev mem c 1 1 root kmem 0640: failed
...
```

It would be nice if upstream provided stable URLs. Pushed after changing to general `mirror://debian`, and picked to 14.12.
