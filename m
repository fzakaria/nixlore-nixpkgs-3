From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta: fails to run due to missing libgtk-3.so.0
Date: Sat, 08 Jul 2017 18:07:52 +0000
Message-ID: <27241.c313872014@nixpkgs.nixlore.dev>
In-Reply-To: <27241@nixpkgs.nixlore.dev>
References: <27241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27241#issuecomment-313872014
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
[vaibhavsagar@nixos:~]$ ldd /nix/store/5v3yy53mczjq3qpxixfaghr0wjxjsa4v-google-chrome-beta-59.0.3071.47/bin/google-chrome-beta
        not a dynamic executable
```

Are you not able to reproduce this issue?
