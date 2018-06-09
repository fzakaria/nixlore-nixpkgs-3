From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: change location config file
Date: Sat, 09 Jun 2018 17:59:06 +0000
Message-ID: <41744.c395987943@nixpkgs.nixlore.dev>
In-Reply-To: <41744@nixpkgs.nixlore.dev>
References: <41744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41744#issuecomment-395987943
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
l /etc/ssh/sshd_config                                                                                                                                 
lrwxrwxrwx 1 root root 27 июн  9 11:54 /etc/ssh/sshd_config -> /etc/static/ssh/sshd_config

l /etc/static/ssh/sshd_config                                                                                                                          
lrwxrwxrwx 1 root root 59 янв  1  1970 /etc/static/ssh/sshd_config -> /nix/store/rpn69zmjl0gx25bzmm2rkpkn05dz3wwp-etc-sshd_config
```
