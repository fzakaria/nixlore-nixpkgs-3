From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: make systemd create /run directory for us
Date: Sat, 04 Aug 2018 06:28:44 +0000
Message-ID: <44392.c410427670@nixpkgs.nixlore.dev>
In-Reply-To: <44392@nixpkgs.nixlore.dev>
References: <44392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44392#issuecomment-410427670
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test throw:

```
IOError: [Errno 2] No such file or directory: '/var/db/graphite/log/webapp/info.log'
```

this looks like something else is incorrect in the module.
