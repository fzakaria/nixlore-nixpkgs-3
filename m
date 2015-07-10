From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtox on master missing 99% of in-application icons
Date: Fri, 10 Jul 2015 23:02:25 +0000
Message-ID: <8648.c120547466@nixpkgs.nixlore.dev>
In-Reply-To: <8648@nixpkgs.nixlore.dev>
References: <8648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8648#issuecomment-120547466
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I see, for example for the friendlist widget code -- which is all iconless:

```
    avatar->setPixmap(QPixmap(":img/contact.svg"), Qt::transparent);
    statusPic.setPixmap(QPixmap(":img/status/dot_offline.svg"));
```
