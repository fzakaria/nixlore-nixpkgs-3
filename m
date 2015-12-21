From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maven: 3.3.3 -> 3.3.9
Date: Mon, 21 Dec 2015 15:44:13 +0000
Message-ID: <11867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11867
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built with `nix-build -A maven`
- Installed with `nix-env -f . -i apache-maven`
- `mvn --version` output:

```
Apache Maven 3.3.9 (bb52d8502b132ec0a5a3f4c09453c07478323dc5; 2015-11-10T11:41:47-05:00)
Maven home: /nix/store/cnhs5s8i5x89kkxq2bmpzrzg3km7cw5h-apache-maven-3.3.9/maven
Java version: 1.7.0-u60-unofficial, vendor: Oracle Corporation
Java home: /nix/store/b2bzzfqcvkdz332nvvrh7xd6y8zs1f4g-openjdk-7u60b30/jre
Default locale: en_US, platform encoding: UTF-8
OS name: "mac os x", version: "10.11.2", arch: "x86_64", family: "mac"
```

Tested against an actual Java/Maven project, everything looks good

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11867
base-commit: 29c676e73d1efa2f6bfcafecebc1931962d6103c
