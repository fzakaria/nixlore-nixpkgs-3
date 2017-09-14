From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite download loop when cache.nixos.org is unreachable
Date: Thu, 14 Sep 2017 19:36:07 +0000
Message-ID: <29390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29390
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cache.nixos.org is unreachange (described in #29389), when I run `nixos-rebuild`, I get infinite loop of
```
download-from-binary-cache.pl: could not download ‘https://cache.nixos.org/8bbja62mzarn9rlz674phw4l5jxfyfcq.narinfo’ (Curl error 22)
```

It seems this should stop after several tries, but it doesn't.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29390
