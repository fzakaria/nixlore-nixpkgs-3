From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Mon, 09 Jul 2018 23:01:42 +0000
Message-ID: <41651.c403646405@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-403646405
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of `ls -la /etc/hosts` for your system?

For me, it's:
```
[ryantm@machine:~/p/nixpkgs]$ ls -la /etc/hosts  
lrwxrwxrwx 1 root root 17 Jun  5 21:44 /etc/hosts -> /etc/static/hosts 
```
