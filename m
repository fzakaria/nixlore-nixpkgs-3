From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg22: 404 on PHID-FILE (SKS?) patch
Date: Wed, 03 Jul 2019 15:09:59 +0000
Message-ID: <64256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64256
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building '/mnt/home/sw/nix/store/mi5rc63cmj951frls41lp4yhx4gisq68-file.drv'...

trying https://files.gnupg.net/file/data/qmxjhc6kuja3orybj7st/PHID-FILE-vvzlnw36427pdnug2amc/file
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download file from any mirror
builder for '/mnt/home/sw/nix/store/mi5rc63cmj951frls41lp4yhx4gisq68-file.drv' failed with exit code 1
cannot build derivation '/mnt/home/sw/nix/store/8yx4hmfhq4q7qc7h1q2na8ynhb1lyl9j-gnupg-2.2.16.drv': 1 dependencies couldn't be built
```

Looks like this patch was just added in #63964 #63952 ba23c14b842e but the file doesn't seem to exist (or perhaps the files.gnupg.net server is broken).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64256
