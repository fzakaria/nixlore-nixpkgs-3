From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Fri, 13 Apr 2018 16:02:41 +0000
Message-ID: <38738.c381182552@nixpkgs.nixlore.dev>
In-Reply-To: <38738@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#issuecomment-381182552
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It must doing something weird because the following works:

```python
python3 -c 'import locale; locale.setlocale(locale.LC_TIME, "en_DK.UTF-8")'
```
