From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Print old + new UID/GID when "warning: not applying GID change of group xyz"
Date: Fri, 01 Jan 2016 09:03:18 +0000
Message-ID: <9217.c168294484@nixpkgs.nixlore.dev>
In-Reply-To: <9217@nixpkgs.nixlore.dev>
References: <9217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9217#issuecomment-168294484
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant was that instead of

```
warning: not applying GID change of group ‘munin’
```

the message could be

```
warning: not applying GID change of group ‘munin’ (UID x -> y)
```
