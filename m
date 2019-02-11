From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] lxqt: 0.13.0 -> 0.14.0
Date: Mon, 11 Feb 2019 10:24:25 +0000
Message-ID: <55365.c462278577@nixpkgs.nixlore.dev>
In-Reply-To: <55365@nixpkgs.nixlore.dev>
References: <55365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55365#issuecomment-462278577
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Additionally, I've noticed translations we're broken in Plasma. are they working here?
(possibly non-related issue)

It seems to work well:

```
$ LANG=pt_BR.UTF-8 result/bin/lxqt-about
```

![lxqt-about-pt](https://user-images.githubusercontent.com/1217934/52557741-76735800-2dd7-11e9-9572-a06d33b24028.png)


```
$ LANG=fr_FR.UTF-8 result/bin/lxqt-about
```
![lxqt-about-fr](https://user-images.githubusercontent.com/1217934/52557749-7c693900-2dd7-11e9-9fd3-309722a22325.png)
