From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Add "Notify maintainers" section
Date: Mon, 29 Jul 2019 22:49:31 +0000
Message-ID: <65581.c516191293@nixpkgs.nixlore.dev>
In-Reply-To: <65581@nixpkgs.nixlore.dev>
References: <65581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65581#issuecomment-516191293
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure who are the maintainers of PULL_REQUEST_TEMPLATE. Sorry to bug you but could you help out?

Typically anyone who uses the `PULL_REQUEST_TEMPLATE` chimes in on a change like this.

(last time that did include me #58098)

---

There's currently so many ways to notify people, i.e `maintainers` in meta get automatically pinged by `ofborg` but I typically do this exact thing like

```
blah blah beginning of pr template

---

cc @someone 
```

so I don't see a reason why not to encourage people to actively find people to look after their change in this sense.
