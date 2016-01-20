From: "enko" <enko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to specify interface for defaultGateway6
Date: Wed, 20 Jan 2016 14:45:46 +0000
Message-ID: <12500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12500
X-GitHub-Login: enko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a ipv6-linklocal address as my default gateway, but it seems to me I cant specify the device for defaultGateway6?

I am doing something like this:

```
ip -6 route add default via fe80::5054:ff:f39f:a314 dev eth0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12500
