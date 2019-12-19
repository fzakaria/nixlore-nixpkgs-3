From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Major arm regressions on hydra
Date: Thu, 19 Dec 2019 22:10:25 +0000
Message-ID: <76064.c567700040@nixpkgs.nixlore.dev>
In-Reply-To: <76064@nixpkgs.nixlore.dev>
References: <76064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76064#issuecomment-567700040
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Array.from(document.querySelectorAll('tr')).filter(row => row.querySelector('.build-status[title="Failed"]') == null).forEach(el => el.parentNode.removeChild(el))
```

helps filtering it to causes.

Another high stakes package is pygobject2 https://hydra.nixos.org/build/108541385/nixlog/1 but it seems to be fixed on master.
