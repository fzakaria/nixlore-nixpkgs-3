From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.8.7 -> 0.9.3
Date: Fri, 28 Jun 2019 09:51:04 +0000
Message-ID: <63854.c506676005@nixpkgs.nixlore.dev>
In-Reply-To: <63854@nixpkgs.nixlore.dev>
References: <63854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63854#issuecomment-506676005
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg @risicle Please take another look. I added `-tags nonvidia` which disables nVidia support and now it works even on NixOS:

```
[nikola@zrh-3:~/nixpkgs]$ result-bin/bin/nomad --version
Nomad v0.9.3
```
