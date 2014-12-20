From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups does not detect my wireless printer
Date: Sat, 20 Dec 2014 09:37:38 +0000
Message-ID: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an Epson L355 wireless printer that is not being detected by cups on my nixos system. It is detected in both arch linux and gentoo linux. What should I do to have it detected in nixos?

```
$ nixos-version
15.05pre54730.cbe467e (Caterpillar)
```

Under gentoo and arch it is detected as `lpd://192.168.1.129:515/PASSTHRU`

Among the changes included in CUPS 2.0.1 there is the entry _Added systemd support for cups-lpd_. Can it be related? gentoo has cups-2.0.1, but nixos has cups-1.7.5. Would it help if cups is updated from version 1.7.5 to version 2.0.1 in nixos?

/cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5409
