From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Tue, 10 Jul 2018 16:26:47 +0000
Message-ID: <41651.c403884387@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-403884387
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm 
I get:
```
ls -la /etc/hosts
lrwxrwxrwx 1 root root 17  9 jul 18:46 /etc/hosts -> /etc/static/hosts

```
