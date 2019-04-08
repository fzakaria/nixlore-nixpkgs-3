From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: use nginxfmt and gixy
Date: Mon, 08 Apr 2019 12:02:34 +0000
Message-ID: <57979.c480802920@nixpkgs.nixlore.dev>
In-Reply-To: <57979@nixpkgs.nixlore.dev>
References: <57979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57979#issuecomment-480802920
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error work this code 
```
location /example { allow 192.168.0.0/16; deny all; }
```
result
```
  location /example {
    allow 192.168.0.0/16;
    deny all;
  }
  ;
```
character is added `;`
